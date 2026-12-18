# Money Tracker

## Présentation du projet

**Money Tracker** est un projet de conception et de gestion d'une base de données SQL pour une application de gestion des finances personnelles.

L'objectif est de permettre aux utilisateurs d'enregistrer leurs revenus et leurs dépenses, de consulter leur historique de transactions et d'obtenir des statistiques pour mieux comprendre leur situation financière.

Ce projet met en pratique les fondamentaux du SQL à travers la création d'une base de données relationnelle, la manipulation des données et l'utilisation de requêtes permettant d'extraire des informations financières.

## Technologies utilisées

- **MySQL** : création et gestion de la base de données.
- **SQL** : création des tables, insertion, modification, suppression, recherche et calculs.
- **Docker** : environnement de base de données.
- **phpMyAdmin** : interface de gestion et de consultation de la base de données.

## Structure de la base de données

La base de données s'appelle `money_tracker` et contient deux tables principales :

### 1. Table `categories`

Permet de classer les transactions par catégorie.

| Colonne | Description |
|---|---|
| `id` | Identifiant unique (clé primaire) |
| `name` | Nom de la catégorie (obligatoire et unique) |
| `description` | Description de la catégorie (facultative) |

### 2. Table `transactions`

Permet d'enregistrer les revenus et les dépenses.

| Colonne | Description |
|---|---|
| `id` | Identifiant unique (clé primaire) |
| `amount` | Montant de la transaction |
| `description` | Description de la transaction |
| `type` | Type : `income` ou `expense` |
| `transaction_date` | Date de la transaction |
| `category_id` | Référence à une catégorie (clé étrangère) |

### Relation entre les tables

Une catégorie peut être associée à plusieurs transactions, tandis qu'une transaction appartient à une seule catégorie.

**Relation : One-to-Many (1:N)**

## Fonctionnalités SQL

### Création de la base de données
- Création de la base de données `money_tracker`.
- Création des tables `categories` et `transactions`.
- Définition des clés primaires et étrangères.
- Ajout des contraintes : `NOT NULL`, `UNIQUE`, `CHECK` et autres contraintes nécessaires.

### Insertion et manipulation des données
- Insertion d'au moins 6 catégories.
- Insertion d'au moins 30 transactions.
- Modification d'une transaction existante.
- Suppression d'une transaction existante.

### Recherche et filtrage
- Affichage de toutes les transactions.
- Filtrage des revenus et des dépenses.
- Recherche des transactions dont le montant dépasse 500 DH.
- Recherche entre deux dates.
- Filtrage par catégorie.
- Recherche par mot-clé dans la description.
- Tri par date ou par montant.
- Affichage des 5 transactions les plus élevées.
- Affichage des 10 dernières transactions.

### Calculs et statistiques financières
- Calcul du total des revenus.
- Calcul du total des dépenses.
- Calcul du solde actuel.
- Comptage du nombre total de transactions.
- Calcul du montant moyen des dépenses.
- Identification de la dépense la plus élevée et la moins élevée.
- Calcul des revenus et dépenses pour un mois précis.

## Installation et utilisation

### Prérequis

- Docker Desktop
- MySQL
- Visual Studio Code

### Étapes d'installation

**1. Cloner le repository**

```bash
git clone <URL_DU_REPOSITORY>
```

**2. Accéder au projet**

```bash
cd money_tracker
```

**3. Démarrer l'environnement Docker**

```bash
docker compose up -d
```

**4. Créer la base de données**

Exécuter le fichier `database.sql` dans MySQL :

```bash
mysql -u root -p < database.sql
```

**5. Insérer les données**

```bash
mysql -u root -p money_tracker < data.sql
```

**6. Exécuter les requêtes SQL**

Ouvrir le fichier `queries.sql` et exécuter les requêtes dans MySQL pour consulter les résultats.

## Objectifs pédagogiques

Ce projet permet de développer les compétences suivantes :

- Concevoir une base de données relationnelle.
- Comprendre et utiliser les clés primaires et étrangères.
- Maîtriser les commandes SQL : `CREATE`, `INSERT`, `UPDATE` et `DELETE`.
- Utiliser les clauses `SELECT`, `WHERE`, `ORDER BY`, `GROUP BY` et `HAVING`.
- Maîtriser les fonctions d'agrégation : `COUNT()`, `SUM()`, `AVG()`, `MAX()` et `MIN()`.
- Organiser et sécuriser les données.
- Exploiter les données à travers des requêtes SQL.
