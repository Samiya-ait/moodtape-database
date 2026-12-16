# moodtape-database

## Description

Moodtape est une plateforme musicale qui permet aux utilisateurs de
découvrir et d'organiser des morceaux selon leurs humeurs : Study, Gym,
Chill, Road Trip et Party.

Ce projet consiste à concevoir, créer et gérer une base de données
relationnelle avec MySQL 8, en utilisant Docker pour exécuter le serveur
de base de données.

## Technologies

-   **MySQL 8** : création et gestion de la base de données.
-   **Docker** : exécution du serveur MySQL dans un conteneur.
-   **SQL** : définition des tables, manipulation des données et
    réalisation des requêtes.
-   **Git & GitHub** : gestion des versions et hébergement du projet.

## Diagramme Entité-Relation (ERD)

Le diagramme ERD représente la structure de la base de données, les
différentes entités ainsi que leurs relations.

![Diagramme ERD](captures/ERD_moodtape.png)

## Structure de la base de données

La base de données `moodtape` contient deux tables principales.

### 1. Table `playlists`

Elle permet de stocker les informations relatives aux playlists :

-   Identifiant de la playlist.
-   Nom de la playlist.
-   Nom d'utilisateur du créateur.
-   Humeur associée.
-   Visibilité (publique ou privée).
-   Date de création.

### 2. Table `morceaux`

Elle permet de stocker les informations relatives aux morceaux musicaux
:

-   Identifiant du morceau.
-   Titre.
-   Artiste.
-   Genre musical.
-   Durée en secondes.
-   Année de sortie.
-   Nombre d'écoutes.
-   Date d'ajout.
-   Identifiant de la playlist associée.

### Relation entre les tables

La relation entre `playlists` et `morceaux` est de type **One-to-Many
(1:N)** :

-   Une playlist peut contenir plusieurs morceaux.
-   Un morceau appartient à une seule playlist.

La suppression d'une playlist entraîne automatiquement la suppression de
ses morceaux associés grâce à la contrainte `ON DELETE CASCADE`.

## Structure du projet

-   `schema.sql` : création de la structure de la base de données.
-   `seed.sql` : insertion des données initiales.
-   `crud.sql` : opérations CRUD.
-   `queries.sql` : requêtes SQL des cinq niveaux.
-   `captures/` : captures d'écran de l'exécution des commandes et des
    requêtes.
