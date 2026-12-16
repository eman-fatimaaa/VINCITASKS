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

#### Étape 3 — Publication automatique de l'image Docker

Création du workflow `.github/workflows/cd.yml` afin
d'automatiser la construction et la publication des
images Docker sur GitHub Container Registry (GHCR).

Le pipeline est déclenché lors d'un push sur main
ou de la publication d'un tag de version.

- Utilisation de Docker Buildx pour la construction.
- Authentification sécurisée avec GITHUB_TOKEN.
- Permissions minimales : contents read et packages write.
- Génération automatique des tags SHA et SemVer.
- Transmission de la version avec APP_VERSION.
- Mise en cache des couches Docker pour optimiser les builds.

Cette automatisation permet de produire des images
versionnées et prêtes à être déployées, sans intervention
manuelle.

## Jour 3 – Sécurité dans le pipeline (secrets, SAST, SCA)

## Jour 4 – DAST, non-régression, performance du pipeline
