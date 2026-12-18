# Rapport de TP – CI/CD M1

Nom(s) : Eman Fatima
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

## Jour 3 — Sécuriser le pipeline (Shift Left)

### TP 3A — Chasse aux secrets et durcissement

#### Étape 1 — Inventaire des secrets

Analyse du dépôt et de son historique Git avec Gitleaks.

Résultats :
- Nombre de commits analysés : 27.
- Nombre de secrets potentiels détectés : 1.

| Fichier et ligne | Règle Gitleaks | Classification | Justification |
|---|---|---|---|
| app/config.py:10 | generic-api-key | Secret potentiel | Clé d'accès codée en dur, présentant une entropie élevée. Sa validité réelle reste à confirmer. |

##### Analyse statique avec Bandit

Bandit a analysé 109 lignes de code Python et détecté
5 anomalies : 2 de sévérité faible et 3 de sévérité moyenne.

| Règle | Fichier | Anomalie | Sévérité |
|---|---|---|---|
| B104 | wsgi.py:6 | Écoute sur toutes les interfaces | Moyenne |
| B105 | app/config.py:8 | SECRET_KEY codée en dur | Faible |
| B105 | app/config.py:10 | Clé de stockage codée en dur | Faible |
| B608 | app/routes.py:68 | Risque d'injection SQL | Moyenne |
| B506 | app/routes.py:76 | Chargement YAML non sécurisé | Moyenne |

##### Comparaison des outils

Gitleaks recherche les secrets exposés dans le code
source et dans l'historique Git à partir de motifs
et de caractéristiques telles que l'entropie.

Bandit analyse le code Python afin d'identifier les
pratiques de programmation non sécurisées.

Les deux outils détectent la clé de stockage codée
en dur. Bandit détecte également une autre clé
secrète ainsi que plusieurs vulnérabilités applicatives.

Ces outils sont donc complémentaires.

#### Étape 2 — Procédure de remédiation

En cas de découverte d'un secret exposé dans le dépôt Git,
la procédure suivante doit être appliquée :

1. Révoquer immédiatement le secret compromis afin
   d'empêcher toute utilisation frauduleuse, conformément
   à la règle R1 de la PSSI (24 heures maximum).

2. Informer le RSSI, l'équipe DevOps et le responsable
   du service concerné.

3. Analyser les journaux d'accès, les authentifications,
   les opérations inhabituelles et les éventuelles
   utilisations non autorisées du secret.

4. Générer un nouveau secret et le stocker dans un
   gestionnaire de secrets sécurisé.

5. Supprimer les valeurs sensibles du code source
   et les remplacer par des variables d'environnement.

6. Évaluer la nécessité de réécrire l'historique Git.

7. Mettre en place des contrôles automatiques afin
   d'éviter une nouvelle exposition.

##### Réécriture de l'historique Git

La réécriture de l'historique permet de supprimer les
secrets des anciens commits, mais présente plusieurs risques :

- Modification des identifiants des commits.
- Invalidation des signatures existantes.
- Désynchronisation des dépôts des collaborateurs.
- Perturbation des branches, tags et Pull Requests.

Elle ne permet pas de supprimer les copies déjà téléchargées
ni d'empêcher l'utilisation d'un secret encore actif.

La révocation du secret reste donc prioritaire.

Dans le cadre du TP VinciTasks, l'historique sera conservé
afin de démontrer la détection des secrets dans les anciens
commits. Seuls les secrets confirmés comme fictifs ou
révoqués pourront faire l'objet d'une exclusion documentée.

#### Étape 3 — Externalisation des secrets

Les valeurs sensibles codées en dur dans app/config.py
ont été remplacées par des variables d'environnement
accessibles avec os.environ.get().

Un nouveau SECRET_KEY a été généré et stocké dans les
secrets de l'environnement production sur GitHub.

Le pipeline CD transmet ce secret au script deploy.sh,
qui l'injecte dans le conteneur Docker avec l'option
-e SECRET_KEY.

Le workflow de rollback utilise également ce mécanisme.

Cette configuration évite de stocker les secrets dans
le code source et dans les images Docker.
##### Vérification après externalisation des secrets

| Contrôle | Résultat |
|---|---|
| Pytest | 9 tests réussis en 0.06 s |
| Ruff | All checks passed |
| Bandit avant correction | 5 alertes |
| Bandit après correction | 3 alertes |
| Alertes B105 | 0 |

Les deux alertes B105 ont disparu après le remplacement
des secrets codés en dur par des variables d'environnement.

Les tests fonctionnels restent valides, ce qui confirme
l'absence de régression détectée par les tests existants.

Les trois alertes restantes (B104, B608 et B506)
seront traitées lors de l'étape de remédiation.

##### Vérification des hooks pre-commit

Les hooks Gitleaks et Ruff ont été installés et
exécutés avec succès.

Un faux jeton GitHub a ensuite été ajouté volontairement
afin de tester le mécanisme de protection.

Gitleaks a détecté le secret fictif et bloqué le commit
avant son enregistrement dans l'historique Git.

Le fichier de test a ensuite été supprimé.
![Rejet de commit](captures/rejet-commit.png)

##### Première exécution de Gitleaks en CI

La première exécution du workflow Security a échoué
avec un code de sortie égal à 1.

Gitleaks a détecté un identifiant de stockage dans
l'historique Git :

- Fichier : app/config.py
- Ligne : 9
- Règle : aws-access-token

Cette détection confirme que la suppression des secrets
dans le code actuel ne suffit pas à supprimer leur
présence dans les anciens commits.

#### Étape 5 — Durcissement des workflows

Les quatre workflows CI, CD, Security et Rollback
ont été durcis conformément au principe du moindre
privilège.

Mesures appliquées :

- Désactivation des permissions globales avec
  `permissions: {}`.
- Attribution des permissions nécessaires à chaque job.
- Désactivation de la persistance des identifiants
  Git avec `persist-credentials: false`.
- Épinglage des actions checkout et setup-python
  par SHA de commit complet.
- Vérification de l'absence d'injection directe
  des expressions github.event dans les commandes shell.
- Utilisation de variables d'environnement pour
  transmettre les paramètres aux scripts.
- Validation du format de version lors du rollback.

Ces mesures réduisent les risques d'élévation de
privilèges, d'injection de commandes et de compromission
de la chaîne d'approvisionnement logicielle.

Cette étape contribue notamment au respect de la
règle R7 de la PSSI.

#### Étape 6 — Configuration de Dependabot

Le fichier `.github/dependabot.yml` a été créé afin
d'automatiser la surveillance des dépendances.

Trois écosystèmes sont surveillés :

- pip : dépendances Python.
- github-actions : actions utilisées dans les workflows.
- docker : images de base des conteneurs.

La fréquence de vérification est hebdomadaire.

Dependabot propose automatiquement des Pull Requests
pour mettre à jour les dépendances concernées.

Ce mécanisme contribue à la réduction des risques
liés aux dépendances obsolètes et vulnérables.

##### Vérification de Dependabot

Après l'intégration de la configuration sur main,
Dependabot a automatiquement ouvert 10 Pull Requests :

- 5 mises à jour de dépendances Python.
- 4 mises à jour des actions GitHub.
- 1 mise à jour de l'image de base Docker.

Les workflows CI et Security sont automatiquement
déclenchés sur les Pull Requests proposées.

Aucune Pull Request Dependabot n'a été fusionnée
à cette étape, conformément aux consignes du TP.

![Pull Requests Dependabot](captures/dependabot-pr.png)

### TP 3B — Pipeline de sécurité

#### Étape 7 — Intégration des contrôles de sécurité

Le workflow security.yml a été complété avec cinq
jobs exécutés en parallèle :

| Job | Outil | Objectif | Bloquant |
|---|---|---|---|
| secrets | Gitleaks | Détection des secrets | Oui |
| sast | Semgrep | Analyse statique du code | Non |
| bandit | Bandit | Analyse de sécurité Python | Oui |
| sca | pip-audit et Trivy | Analyse des dépendances | Oui |
| image | Trivy | Analyse de l'image Docker | Oui |

Les analyses sont déclenchées lors des push sur main,
des Pull Requests, manuellement et chaque lundi
à 06h00 UTC.

Les résultats Semgrep sont exportés au format SARIF
et transmis à GitHub Code Scanning.

Un inventaire des composants logiciels (SBOM) est
généré au format CycloneDX et conservé pendant 90 jours.

Les vulnérabilités de sévérité haute ou critique
disposant d'un correctif sont bloquantes dans Trivy.

Bandit bloque les anomalies de sévérité moyenne
ou supérieure.

##### Première exécution du pipeline de sécurité

| Contrôle | Résultat |
|---|---|
| Gitleaks | Succès |
| Semgrep | Job réussi |
| Bandit | 3 anomalies de sévérité moyenne |
| pip-audit | 25 vulnérabilités signalées dans 4 dépendances |
| Trivy filesystem | Succès |
| Trivy image | Vulnérabilités détectées |
| Génération du SBOM | Succès |

Les dépendances Python concernées sont Flask,
Werkzeug, Jinja2 et Requests.

Trivy a également détecté des vulnérabilités dans
les composants système de l'image Docker, notamment
OpenSSL et passwd.

L'échec du pipeline est attendu et démontre le
fonctionnement des contrôles de sécurité bloquants.

La génération du SBOM reste possible malgré
l'échec de l'analyse de l'image.

##### Vérification des preuves de sécurité

Le rapport SARIF généré par Semgrep a été validé
et transmis avec succès à GitHub Code Scanning.

Le SBOM a également été généré et archivé malgré
l'échec du scan de l'image Docker.

- Nom de l'artefact : vincitasks-sbom.
- Taille : 12.2 KB.
- Format configuré : CycloneDX.
- Durée de conservation configurée : 90 jours.

![Upload SARIF](captures/semgrep-sarif.png)

![Artefact SBOM](captures/sbom-artifact.png)

##### Analyse des résultats dans GitHub Code Scanning

Le rapport SARIF produit par Semgrep a permis
d'afficher 18 alertes de sécurité dans GitHub
Code Scanning pour la Pull Request #28.

### Étape 8 · Rendre les contrôles obligatoires
Les principales anomalies observées sont :

| Anomalie | Fichier | Niveau |
|---|---|---|
| Chargement YAML non sécurisé | app/routes.py:76 | Error |
| Injection SQL | app/routes.py:68 | Error |
| Configuration réseau non sécurisée | wsgi.py:6 | Warning |
| Utilisation de tags GitHub Actions mutables | .github/workflows/ | Warning |

Semgrep confirme les vulnérabilités applicatives
détectées par Bandit et identifie également des
risques liés à la chaîne d'approvisionnement logicielle.

![Alertes Code Scanning](captures/code-scanning-alerts.png)

### TP 3C — Remédiation, non-régression et conformité

#### Étape 9 — Correction des vulnérabilités

##### 9.1 — Injection SQL (B608)

Un test de non-régression a été ajouté dans
tests/test_security.py avant la correction du code.

- Phase RED : le test échoue sur le code vulnérable.
- Correction : remplacement de la concaténation SQL
  par une requête paramétrée.
- Phase GREEN : le test de sécurité réussit.

Les paramètres fournis par l'utilisateur sont désormais
traités comme des données et non comme des instructions SQL.

Cette correction prévient les injections SQL dans
la fonctionnalité de recherche.
![Test SQL Injection](captures/test_sql_injection.png)

### Étape 10 — Mise à jour des dépendances

L'analyse initiale avec pip-audit a identifié 25 vulnérabilités
dans quatre dépendances Python.

| Dépendance | Ancienne version | Nouvelle version |
|---|---|---|
| Flask | 3.0.3 | 3.1.3 |
| Werkzeug | 3.0.3 | 3.1.9 |
| Jinja2 | 3.1.4 | 3.1.6 |
| Requests | 2.31.0 | 2.33.0 |

Les versions ont été mises à jour dans requirements.txt.
Le conteneur Docker a ensuite été reconstruit afin de vérifier
que les nouvelles versions étaient effectivement installées.

L'analyse Trivy a également identifié 11 vulnérabilités HIGH
disposant d'un correctif dans les paquets système Debian.

Le Dockerfile a été modifié pour appliquer les mises à jour
de sécurité des paquets système.

| Indicateur | Avant correction | Après correction |
|---|---:|---:|
| Vulnérabilités HIGH | 60 | 49 |
| Vulnérabilités CRITICAL | 0 | 0 |
| Vulnérabilités HIGH avec correctif | 11 | 0 |

Le scan Trivy final ne détecte aucune vulnérabilité HIGH
ou CRITICAL disposant d'un correctif disponible.

### Étape 11 — Gestion des dérogations de sécurité

Après la mise à jour des dépendances et des paquets système,
49 vulnérabilités de sévérité HIGH restent détectées par Trivy,
sans correctif disponible au moment de l'analyse.

Un fichier .trivyignore a été créé pour documenter une demande
de dérogation conformément à la règle R8 de la PSSI.

| Critère | Description |
|---|---|
| Identifiant | CVE-2026-76642 |
| Composant | bsdutils (util-linux) |
| Sévérité | HIGH |
| Justification | Aucun correctif disponible |
| Mesure compensatoire | Exécution du conteneur sans privilèges root |
| Validateur | RSSI — validation à obtenir |
| Date de demande | 18/12/2026 |
| Expiration proposée | 17/01/2027 |

La durée proposée de la dérogation respecte la limite de
30 jours imposée par la PSSI.

La vulnérabilité reste commentée dans .trivyignore en attendant
la validation du RSSI. Aucune exclusion active n'a été appliquée.

Une réévaluation devra être effectuée dès qu'un correctif
sera disponible.

### Étape 12 — Matrice de conformité PSSI

| Règle | Contrôle automatisé | Où dans le pipeline | Preuve produite | Limite ou risque résiduel |
|---|---|---|---|---|
| R1 | Détection des secrets avec Gitleaks en CI et pre-commit | security.yml / pre-commit | Logs Gitleaks et refus d'un commit contenant un faux secret | La révocation sous 24 h nécessite une intervention humaine. |
| R2 | Protection de main et approbation du déploiement | Branch protection / environnement production | Historique des PR et des déploiements | La revue par une personne distincte doit être vérifiée. |
| R3 | Analyse des dépendances et des images avec pip-audit et Trivy | Jobs sca et image | Rapports avant/après : 0 vulnérabilité HIGH ou CRITICAL avec correctif disponible dans l'image | 49 vulnérabilités HIGH sans correctif restent à surveiller. |
| R4 | Analyse statique avec Bandit et Semgrep | Jobs bandit et sast | Rapport Bandit sans alerte et rapport SARIF | Couverture partielle : Semgrep est non bloquant. |
| R5 | Image minimale, utilisateur non-root et scan Trivy | Dockerfile / job image | Résultats Trivy et configuration Docker | Vérifier que la publication dépend du succès du scan de sécurité. |
| R6 | Génération d'un SBOM au format CycloneDX | Job image | Artefact SBOM | Vérifier l'association du SBOM à chaque version livrée. |
| R7 | Permissions minimales et externalisation des secrets | Workflows GitHub Actions / environnement production | Configuration des permissions et des secrets | Une revue régulière des droits reste nécessaire. |
| R8 | Documentation des dérogations dans .trivyignore | Gestion des exceptions Trivy | Exception documentée avec justification et date d'expiration | La validation du RSSI et le contrôle de l'expiration ne sont pas automatisés. |
| R9 | Non couverte | Aucun job DAST | Aucune preuve DAST | Proposition : intégrer OWASP ZAP dans un environnement de recette avant le déploiement. |
| R10 | Conservation des artefacts de sécurité | GitHub Actions / upload-artifact | SBOM configuré pour une conservation de 90 jours | Vérifier la rétention des journaux des workflows à 90 jours minimum. |

### Conclusion

Le pipeline VinciTasks intègre désormais une démarche DevSecOps
et applique le principe du shift left.

Les vulnérabilités liées à l'injection SQL, à la désérialisation YAML
et à la configuration du serveur ont été corrigées et couvertes
par des tests de non-régression.

Les dépendances Python et les paquets système de l'image Docker
ont été mis à jour. Le scan Trivy final ne détecte aucune
vulnérabilité HIGH ou CRITICAL disposant d'un correctif.

Les risques résiduels restent identifiés et documentés.
Des améliorations sont proposées pour les règles partiellement
couvertes ou non couvertes.

## Jour 4 – DAST, non-régression, performance du pipeline
