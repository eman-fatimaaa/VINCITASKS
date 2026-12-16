# Rapport de TP – CI/CD M1

Nom(s) : Eman Fatima, Remy Dubois, Audrey
Dépôt : https://github.com/eman-fatimaaa/VINCITASKS/tree/feat/priorite-taches

## Jour 1 — Contrôle des changements et intégration continue

### TP 1A — Contrôle des changements

#### Étape 1 — Création du dépôt
- Création du dépôt GitHub et configuration de SSH.
- Configuration de l'environnement Python 3.12.
- Vérification locale avec Pytest et Ruff.

#### Étape 2 — Règles de contribution
- Création du fichier `CODEOWNERS`.
- Création d'un modèle de Pull Request.
- Standardisation du processus de contribution.

#### Étape 3 — Protection de la branche main
- Configuration du ruleset de protection.
- Interdiction des push directs, des push forcés et de la suppression de main.
- Passage obligatoire par une Pull Request.
- Un push direct vers la branche `main` a été tenté afin de vérifier l'efficacité des règles de protection. Le push a été refusé par GitHub.

![Preuve du refus du push direct](captures/refus-push-main.png)

#### Étape 4 — Vérification de la protection
Tentative de push direct vers main. Le refus du push confirme
le bon fonctionnement des règles de protection.

#### Étape 5 — Fonctionnalité priorité
Ajout du champ `priority` avec trois valeurs possibles :
basse, normale et haute. Ajout de tests unitaires et
validation des modifications par une revue de code.

#### Étape 6 — Documentation
Documentation des règles de protection et des résultats
obtenus dans le fichier `RAPPORT.md`.

---

### TP 1B — Premier pipeline CI

#### Étape 7 — Création du workflow CI
Création du fichier `.github/workflows/ci.yml` pour
automatiser l'installation des dépendances, la vérification
du code avec Ruff et les tests avec Pytest.

#### Étape 8 — Observation du pipeline

| Mesure | Résultat |
|---|---|
| Durée totale du job | 10 s |
| Installation des dépendances | 3 s |
| Ruff | Succès |
| Pytest | Succès |

Une erreur d'indentation YAML a été identifiée et corrigée
avec le collaborateur.

#### Étape 9 — Échec volontaire d'un test
Modification du test `test_health` pour provoquer un échec.

- Durée du job : 15 secondes.
- Tests réussis : 8.
- Tests échoués : 1.
- Erreur : `AssertionError: assert 'ok' == 'ko'`.

La modification a ensuite été annulée avec `git revert`.
Cette expérience démontre la capacité du pipeline à détecter
automatiquement les anomalies.

---

### TP 1C — Industrialisation du pipeline

#### Étape 10 — Jobs et matrice Python
- Séparation du pipeline en deux jobs : `lint` et `test`.
- Dépendance entre les jobs avec `needs: lint`.
- Exécution des tests sur Python 3.11 et 3.12.
- Archivage des rapports JUnit XML sous forme d'artefacts.

#### Étape 11 — Cache des dépendances
Activation du cache pip pour réutiliser les packages
précédemment téléchargés et optimiser le temps d'installation.

| Exécution | Python 3.11 | Python 3.12 |
|---|---|---|
| Sans cache | 3 s | 6 s |
| Premier passage | À compléter | À compléter |
| Second passage | À compléter | À compléter |

#### Étape 12 — Pipeline obligatoire
Configuration des checks obligatoires avant la fusion :

- Lint (Ruff)
- Test (Python 3.11)
- Test (Python 3.12)

Une Pull Request dont les tests échouent ne peut pas
être fusionnée.

![Preuve](captures/testCasé.png)

#### Étape 13 — Badge CI et gestion de la concurrence

Un badge CI a été ajouté au README.md afin de visualiser
l'état du pipeline.

La configuration `concurrency` permet d'annuler les
exécutions obsolètes lorsqu'une nouvelle exécution est
déclenchée pour la même référence Git.

Cette configuration optimise l'utilisation des ressources
et évite les exécutions inutiles.

---

### Technologies utilisées

- Git et GitHub
- GitHub Actions
- Python 3.11 et 3.12
- Flask
- Pytest
- Ruff
- YAML
- JUnit XML

### Conclusion

Ce TP permet de mettre en place une chaîne d'intégration
continue sécurisée, automatisée et optimisée, garantissant
la qualité du code avant son intégration dans la branche main.

## Bonus

### Hook pre-commit

Mise en place d'un hook Git `pre-commit` permettant
d'exécuter automatiquement Ruff avant chaque commit.

Si une erreur est détectée, le commit est bloqué jusqu'à
la correction du code.

Cette approche permet de détecter les anomalies plus tôt
dans le cycle de développement et s'inscrit dans la
démarche Shift Left du DevSecOps.

![Preuve](captures/hook-pre-commit.png)

### Bonus — Signature des commits SSH

Configuration de la signature automatique des commits
Git à l'aide d'une clé SSH.

La signature permet de garantir l'intégrité des commits
et de vérifier l'identité associée à la clé de signature.

Le commit `da2584b` a été signé avec succès et vérifié
par GitHub, comme le confirme le badge « Verified ».
La règle `Require signed commits` a été activée afin
d'imposer la signature des commits sur la branche main.

![Vérification de la signature SSH](captures/signature-ssh.png)

### Bonus — GitLab CI

Création d'un pipeline GitLab CI équivalent au pipeline
GitHub Actions dans le fichier `.gitlab-ci.yml`.

Le pipeline comprend :
- Deux stages : lint et test.
- Une matrice Python 3.11 et 3.12.
- La mise en cache des dépendances pip.
- L'archivage des rapports JUnit XML.
- L'annulation automatique des exécutions obsolètes.

GitLab CI utilise une syntaxe basée sur les stages,
les scripts et les images Docker, tandis que GitHub
Actions utilise des jobs, des steps et des actions
réutilisables.

Les deux solutions permettent d'automatiser les
vérifications et d'assurer la qualité du code.

## Jour 2 – Build, versionnement et déploiement continu

### TP 2A — Construction et publication de l'image

#### Étape 1 — Création du Dockerfile

Création d'un Dockerfile multi-stage basé sur Python 3.12-slim
afin de séparer l'installation des dépendances de l'exécution
de l'application.

L'application utilise Gunicorn sur le port 8000 et fonctionne
avec un utilisateur non root (UID 10001).

La version de l'application est configurable avec APP_VERSION.
Un HEALTHCHECK permet de vérifier sa disponibilité via /health.

Le fichier .dockerignore exclut les fichiers inutiles du
contexte de build afin d'optimiser la construction de l'image.

#### Étape 2 — Tests locaux de l'image Docker

L'image Docker a été construite avec la version
`0.0.1-local` et exécutée dans un conteneur.

Résultats des vérifications :

- Endpoint `/health` : status ok.
- Version : 0.0.1-local.
- Utilisateur non root : UID 10001.
- État du conteneur : healthy.
- Port de l'application : 8000.

L'ensemble des vérifications fonctionnelles est réussi.

##### Comparaison des tailles d'images

| Mesure | Python slim | Python complet | Réduction |
|---|---:|---:|---:|
| Utilisation disque | 222 MB | 1.64 GB | 86.5 % |
| Taille du contenu | 47.6 MB | 411 MB | 88.4 % |

L'utilisation de l'image python:3.12-slim permet de
réduire l'utilisation disque d'environ 86.5 %, tout en
conservant le bon fonctionnement de l'application.

Cette optimisation réduit les besoins en stockage,
les temps de transfert et la surface d'attaque potentielle
grâce à la suppression de composants système inutiles.

#### Étape 4 — Publication de la première version

#### Étape 4 — Publication de la première version

Création du tag Git `v1.0.0` afin de déclencher
automatiquement la construction et la publication
de la première version livrable sur GHCR.

Tags disponibles :
- `1.0.0`
- `latest`
- `sha-063dbbe`

Digest de l'image :

`sha256:a1b8d0dcb1e421512dfd9029cb06069fe634d12bf00580a15fbbf848f5534b99`

Le digest a été récupéré à l'aide de la commande :

docker buildx imagetools inspect ghcr.io/eman-fatimaaa/vincitasks:1.0.0

Un tag est une référence lisible et modifiable permettant
d'identifier une version d'image. Un digest est une
empreinte cryptographique immuable permettant de garantir
le déploiement du même contenu en recette et en production.

### TP 2B — Déploiement continu

#### Étape 5 — Création des environnements

Création de deux environnements GitHub :

- `recette` : déploiement automatique sans approbation.
- `production` : approbation obligatoire par le collaborateur
  et interdiction de l'auto-approbation.

Les déploiements sont autorisés uniquement depuis la branche
`main` et les tags correspondant au motif `v*`.

Cette séparation permet de valider l'application en recette
avant son déploiement en production.

#### Étape 6 — Automatisation des déploiements

Création des scripts `deploy.sh` et `smoke-test.sh`
pour automatiser le déploiement et vérifier le bon
fonctionnement de l'application.

Le pipeline CD comprend trois jobs :

- `image` : construction et publication de l'image Docker.
- `deploy-recette` : déploiement automatique et test de fumée.
- `deploy-production` : déploiement après approbation manuelle.

Le digest et la version de l'image sont transmis entre
les jobs grâce aux outputs GitHub Actions.

Le déploiement par digest garantit l'utilisation de la
même image en recette et en production.

Un résumé du déploiement présente l'image, la version,
le commit et l'auteur du déclenchement.

#### Étape 7 — Exécution du processus complet

Le pipeline CD a été déclenché automatiquement après
la fusion de la Pull Request #9 dans main.

| Job | Durée | Statut |
|---|---:|---|
| Construction et publication | 28 s | Succès |
| Déploiement recette | 15 s | Succès |
| Déploiement production | 11 s | Succès |
| Durée totale du pipeline | 66 s | Succès |

Commit : `fa82a68`.

Les trois jobs ont été exécutés avec succès.
Les tests de fumée permettent de vérifier le bon
fonctionnement de l'application après chaque déploiement.

Le déploiement par digest permet d'utiliser la même
image Docker en recette et en production.

![Preuve](captures/leprocessuscomplet.png)
![Preuve](captures/deployment-summary.png)

### TP 2C — Release versionnée et retour arrière

#### Étape 8 — Release automatique

Ajout d'un job release au pipeline CD afin d'automatiser
la publication des releases GitHub.

La release est créée uniquement pour les tags de version
et après la réussite du déploiement en production.

Les notes de version sont générées automatiquement
avec GitHub CLI.

##### Résolution d'un problème d'authentification Docker

Une erreur d'authentification auprès de Docker Hub
empêchait l'initialisation de Docker Buildx.

Le problème a été résolu en ajoutant une étape
d'authentification avant la configuration de Buildx,
avec un jeton d'accès stocké dans les secrets GitHub.

Après correction, le pipeline CD s'est exécuté avec
succès en 69 secondes.

#### Étape 9 — Workflow de retour arrière

Création du workflow `rollback.yml` permettant de restaurer
une version précédente de l'application.

Le workflow est déclenché manuellement avec
`workflow_dispatch` et nécessite la saisie de la version
à restaurer.

Après approbation, l'image est récupérée depuis GHCR,
déployée en production et vérifiée par un test de fumée.

Cette procédure permet de restaurer une version stable
sans reconstruire l'image ni modifier le code source.

#### Étape 10 — Simulation d'un incident en production

Dans le cadre d'une simulation d'incident, la version
1.1.0 a été déclarée défectueuse.

Le workflow de rollback a été déclenché manuellement
afin de restaurer la version stable 1.0.0.

| Mesure | Résultat |
|---|---|
| Version défectueuse | 1.1.0 |
| Version restaurée | 1.0.0 |
| Durée totale du workflow | 56 s |
| Durée du job de rollback | 23 s |
| Approbation manuelle | Validée |
| Test de fumée | Succès |
| Statut final | Succès |

Le retour arrière a été réalisé sans reconstruction
de l'image Docker ni modification du code source.

##### Pistes d'amélioration

- Conserver les images stables en cache sur les serveurs
  afin de réduire le temps de téléchargement.
- Mettre en place des alertes automatiques et une procédure
  d'approbation rapide pour les incidents critiques.

![Retour arrière en production](captures/rollback-production.png)

## Jour 3 – Sécurité dans le pipeline (secrets, SAST, SCA)

## Jour 4 – DAST, non-régression, performance du pipeline
