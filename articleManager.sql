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
('ELEC-003','Montre Connectée Fit', 'Suivi cardiaque, GPS intégré et étanche IP68', 890.00, 20, NOW(),1),
('ELEC-004','Batterie Externe 20000mAh', 'Charge rapide USB-C pour téléphone et tablette', 320.00, 40, NOW(),1),


('VET-001','T-shirt Coton Bio Blanc', 'Coupe classique 100% coton respirant', 150.00, 50, NOW(),2),
('VET-002','Veste en Jean Bleu', 'Veste décontractée avec poches boutonnées', 420.00, 25, NOW(),2),
('VET-003','Baskets Urbaines Noires', 'Semelle amortissante légère pour usage quotidien', 550.00, 18, NOW(),2),
('VET-004','Sweat à Capuche Gris', 'Intérieur polaire doux avec poche kangourou', 300.00, 35, NOW(),2),


('DECO-001','Lampe de Bureau LED', 'Éclairage réglable avec bras articulé en métal', 240.00, 22, NOW(),3),
('DECO-002','Étagère Murale Bois', 'Support flottant en chêne massif 80 cm', 190.00, 30, NOW(),3),
('DECO-003','Vase Céramique Minimaliste', 'Finition mate blanc cassé pour salon', 130.00, 28, NOW(), 3),
('DECO-004','Table Basse Scandinave', 'Plateau blanc et pieds en bois naturel', 950.00, 10, NOW(), 3),


('SPO-001','Tapis de Yoga Antidérapant', 'Épaisseur 6mm avec sangle de transport', 180.00, 45, NOW(), 4),
('SPO-002','Paire d''Haltères 5 kg', 'Revêtement néoprène ergonomique antidérapant', 260.00, 20, NOW(), 4),
('SPO-003','Corde à Sauter Vitesse', 'Câble en acier réglable avec roulements à billes', 95.00, 60, NOW(), 4),
('SPO-004','Sac de Sport 40L', 'Compartiment chaussures séparé et tissu imperméable', 310.00, 25, NOW(), 4),


('GAM-001','Manette Sans Fil Pro', 'Double vibration et batterie rechargeable USB-C', 580.00, 20, NOW(), 5),
('GAM-002','Clavier Mécanique RGB', 'Switchs rouges silencieux et rétroéclairage personnalisable', 720.00, 14, NOW(), 5),
('GAM-003','Souris Gamer 16000 DPI', 'Capteur optique haute précision et poids plume', 390.00, 25, NOW(), 5),
('GAM-004','Casque Gaming Surround 7.1', 'Microphone antibruit rétractable et coussinets confort', 490.00, 18, NOW(), 5);