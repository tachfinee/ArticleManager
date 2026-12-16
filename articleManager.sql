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
    prix INT NOT NULL CHECK (prix >= 0),
    quantite INT NOT NULL CHECK (quantite >= 0),
    date_creation DATE NOT NULL,
    categorie_id INT NOT NULL,
    FOREIGN KEY (categorie_id) REFERENCES categorie(id)
    );


    -- insertion dans la table categorie et article

    INSERT INTO categorie (nom,description)
    VALUES ('electronique','electronic devices'), 
    ('vetement','tout les vetement, t-shirt, verte,chaussure etc'),
    ('decoration','les articles de decoration, rangement, eclerage, meubles etc'),
    ('sport','tout les équipements nécessaire pour vos entraînements'),
    ('gaming','l''univers du jeu video');

    INSERT INTO article (reference,nom,description,prix,quantite,date_creation,categorie_id)
    VALUES ('ELEC-001','Smartphone Pro X', 'Écran OLED 6.5 pouces, 128 Go de stockage, 5G', 4500.00, 15, NOW(),1),
('ELEC-002','Écouteurs Sans Fil ANC', 'Réduction de bruit active et autonomie de 24h', 650.00, 30, NOW(),1),
('ELEC-003','Montre Connectée Fit', 'Suivi cardiaque, GPS intégré et étanche IP68', 890.00, 0, NOW(),1),
('ELEC-004','Batterie Externe 20000mAh', 'Charge rapide USB-C pour téléphone et tablette', 320.00, 40, NOW(),1),


('VET-001','T-shirt Coton Bio Blanc', 'Coupe classique 100% coton respirant', 150.00, 0, NOW(),2),
('VET-002','Veste en Jean Bleu', 'Veste décontractée avec poches boutonnées', 420.00, 25, NOW(),2),
('VET-003','Baskets Urbaines Noires', 'Semelle amortissante légère pour usage quotidien', 550.00, 18, NOW(),2),
('VET-004','Sweat à Capuche Gris', 'Intérieur polaire doux avec poche kangourou', 300.00, 35, NOW(),2),


('SPO-001','Tapis de Yoga Antidérapant', 'Épaisseur 6mm avec sangle de transport', 180.00, 45, NOW(), 4),
('SPO-002','Paire d''Haltères 5 kg', 'Revêtement néoprène ergonomique antidérapant', 260.00, 20, NOW(), 4),
('SPO-003','Corde à Sauter Vitesse', 'Câble en acier réglable avec roulements à billes', 95.00, 60, NOW(), 4),
('SPO-004','Sac de Sport 40L', 'Compartiment chaussures séparé et tissu imperméable', 310.00, 25, NOW(), 4),


('GAM-001','Manette Sans Fil Pro', 'Double vibration et batterie rechargeable USB-C', 580.00, 0, NOW(), 5),
('GAM-002','Clavier Mécanique RGB', 'Switchs rouges silencieux et rétroéclairage personnalisable', 720.00, 14, NOW(), 5),
('GAM-003','Souris Gamer 16000 DPI', 'Capteur optique haute précision et poids plume', 390.00, 25, NOW(), 5),
('GAM-004','Casque Gaming Surround 7.1', 'Microphone antibruit rétractable et coussinets confort', 490.00, 18, NOW(), 5);

-- Gestion des catégories (CRUD)


-- Ajouter une nouvelle catégorie.
INSERT INTO categorie (nom,description) VALUES
    ('librairie','livres, mangas, bd etc');

-- Consulter les informations d'une catégorie par son identifiant.


SELECT * FROM categorie
WHERE id = 2;

-- Modifier le nom et la description d'une catégorie.
UPDATE categorie
SET nom='jeu video', description='les jeu video de touts les consoles'
WHERE id=5;

-- Supprimer une catégorie ne contenant aucun article.

DELETE FROM categorie
WHERE id=3;

-- Gestion des articles (CRUD)

-- Ajouter un nouvel article en l'associant à une catégorie existante.

INSERT INTO article(reference,nom,description,prix,quantite,date_creation,categorie_id) VALUES
('GAM-005','PS5','la console de sony playsattion 5',420,10,NOW(),5);

-- Consulter les informations d'un article par son identifiant.

SELECT * FROM article
WHERE id=28;

-- Modifier les informations, le prix, la quantité ou la catégorie d'un article.

UPDATE article
SET prix=4200, quantite=20
WHERE id=33;

-- Supprimer un article à partir de son identifiant.

DELETE FROM article
WHERE id=29;

-- Requêtes de consultation des données


-- Afficher tous les articles avec le nom de leur catégorie.

SELECT article.nom AS nom_article , categorie.nom AS nom_categorie
FROM article
INNER JOIN categorie ON article.categorie_id=categorie.id;

-- Afficher les articles appartenant à une catégorie donnée.

SELECT * FROM article 
WHERE categorie_id = (SELECT id FROM categorie
                        WHERE nom="electronique"    
                    );

-- Afficher les articles dont le prix est compris entre 100 et 500 DH.

SELECT * FROM article
WHERE prix BETWEEN 100 AND 500;

-- Afficher les articles en rupture de stock.

SELECT * FROM article
WHERE quantite=0;

-- Afficher les articles dont le nom contient un mot-clé donné.

SELECT * FROM article
WHERE nom LIKE '%sport%';

-- Afficher les 5 articles les plus chers par ordre décroissant.

SELECT * FROM article
ORDER BY prix DESC
LIMIT 5;

-- Afficher le nombre total d'articles pour chaque catégorie, y compris les catégories vides.


SELECT count(article.id), categorie.nom FROM article
RIGHT JOIN categorie ON article.categorie_id=categorie.id
GROUP BY categorie.id;

-- Afficher le prix moyen des articles pour chaque catégorie.

SELECT AVG(article.prix),categorie.nom
    FROM article
    INNER JOIN categorie ON article.categorie_id=categorie.id
    GROUP BY categorie.nom;


-- Afficher la valeur totale du stock pour chaque catégorie (prix unitaire multiplié par la quantité).


SELECT SUM(prix*quantite) AS valeur_totale, categorie.nom
FROM article
INNER JOIN categorie ON article.categorie_id=categorie.id
GROUP BY categorie.nom;

-- Afficher les catégories contenant plus de 3 articles.


SELECT COUNT(article.id) AS nombre_articles,categorie.nom
FROM categorie
INNER JOIN article ON article.categorie_id=categorie.id
GROUP BY categorie.id
HAVING COUNT(article.id) > 3;