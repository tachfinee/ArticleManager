# Gestion de catalogue de produits

## Présentation

Projet de conception d'une base de données relationnelle pour gérer les
articles et leurs catégories. Il permet de centraliser les informations
du catalogue et de faciliter leur consultation et leur mise à jour.

## Modélisation

La base de données contient deux entités :

-   **Catégorie** : id, nom, description.
-   **Article** : id, référence, nom, description, prix unitaire,
    quantité en stock, date de création et catégorie.

Une catégorie peut contenir plusieurs articles, tandis qu'un article
appartient à une seule catégorie.

## Fonctionnalités

-   Gestion CRUD des articles et des catégories.
-   Contraintes d'intégrité : clés primaires et étrangères, valeurs
    uniques et contrôles des prix et des quantités.
-   Requêtes SQL : jointures, filtres, tris, recherches et statistiques
    par catégorie.
-   Suivi des ruptures de stock et calcul de la valeur du stock.

## Technologies

-   SQL
-   MySQL
-   MERISE

## Installation et utilisation

1.  Cloner le dépôt :

    ``` bash
    git clone https://github.com/tachfinee/ArticleManager.git
    ```

2.  Ouvrir les scripts SQL dans votre outil de gestion de base de
    données.

3.  Exécuter les scripts dans l'ordre : création de la base et des
    tables, insertion des données, opérations CRUD et requêtes de
    consultation.

## Livrables

-   MCD et MLD.
-   Scripts SQL de création et d'insertion des données.
-   Requêtes SQL de gestion et de consultation.

## Auteur

Projet réalisé dans le cadre de la formation YouCode.
