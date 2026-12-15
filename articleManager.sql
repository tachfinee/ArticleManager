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
    reference VARCHAR(200) NOT NULL UNIQUE,
    nom VARCHAR(200) NOT NULL UNIQUE,
    description VARCHAR(200),
    prix INT NOT NULL CHECK (prix > 0),
    quantite INT NOT NULL CHECK (quantite > 0),
    date_creation DATE NOT NULL,
    categorie_id INT NOT NULL,
    FOREIGN KEY (categorie_id) REFERENCES categorie(id)
    );