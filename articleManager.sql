--  creation de la base de donnée
 CREATE DATABASE catalogue;

-- creation des tables

USE catalogue;

CREATE TABLE categorie(
    id INT PRIMARY KEY AUTO_INCREMENT,
    nom VARCHAR(255) NOT NULL UNIQUE,
    description VARCHAR(250) NOT NULL);

CREATE TABLE article(
    id INT PRIMARY KEY AUTO_INCREMENT,
    reference VARCHAR(255) NOT NULL UNIQUE,
    nom VARCHAR(255) NOT NULL,
    description VARCHAR(255),
    prix INT NOT NULL,
    quantite INT NOT NULL,
    date_creation DATE NOT NULL,
    categorie_id INT NOT NULL,
    FOREIGN KEY (categorie_id) REFERENCES categorie(id) );