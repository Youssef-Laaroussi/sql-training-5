-- Créer la base
CREATE DATABASE Magasin;
USE Magasin;

-- Table Clients
CREATE TABLE Clients (
    id_client INT PRIMARY KEY,
    nom VARCHAR(50),
    age INT,
    ville VARCHAR(50)
);

-- Table Produits
CREATE TABLE Produits (
    id_produit INT PRIMARY KEY,
    nom_produit VARCHAR(50),
    categorie VARCHAR(50),
    prix DECIMAL(10,2)
);

-- Table Commandes
CREATE TABLE Commandes (
    id_commande INT PRIMARY KEY,
    id_client INT,
    id_produit INT,
    quantite INT,
    date_commande DATE,
    FOREIGN KEY (id_client) REFERENCES Clients(id_client),
    FOREIGN KEY (id_produit) REFERENCES Produits(id_produit)
);

-- Table Fournisseurs
CREATE TABLE Fournisseurs (
    id_fournisseur INT PRIMARY KEY,
    nom_fournisseur VARCHAR(50),
    pays VARCHAR(50)
);


-- Clients
INSERT INTO Clients (id_client, nom, age, ville) VALUES
(1,'Adam',25,'Casablanca'),
(2,'Sara',30,'Rabat'),
(3,'Youssef',28,'Marrakech'),
(4,'Lina',22,'Fès'),
(5,'Omar',35,'Tanger'),
(6,'Salma',27,'Casablanca'),
(7,'Karim',31,'Rabat'),
(8,'Nadia',29,'Marrakech'),
(9,'Mehdi',24,'Fès'),
(10,'Amina',26,'Tanger');

-- Produits
INSERT INTO Produits (id_produit, nom_produit, categorie, prix) VALUES
(1,'Ordinateur','Electronique',5000),
(2,'Smartphone','Electronique',3000),
(3,'Table','Meubles',700),
(4,'Chaise','Meubles',150),
(5,'T-shirt','Vêtements',100),
(6,'Jeans','Vêtements',250),
(7,'Casque','Electronique',200),
(8,'Lampe','Meubles',120),
(9,'Pull','Vêtements',180),
(10,'Montre','Accessoires',350),
(11,'Sac','Accessoires',400);

-- Commandes
INSERT INTO Commandes (id_commande, id_client, id_produit, quantite, date_commande) VALUES
(1,1,1,1,'2025-01-05'),
(2,2,2,2,'2025-01-07'),
(3,3,3,1,'2025-01-10'),
(4,4,5,3,'2025-01-11'),
(5,5,6,2,'2025-01-12'),
(6,1,4,1,'2025-01-15'),
(7,6,7,1,'2025-01-16'),
(8,7,8,2,'2025-01-18'),
(9,8,9,1,'2025-01-20'),
(10,9,10,1,'2025-01-22'),
(11,10,11,1,'2025-01-23');

-- Fournisseurs
INSERT INTO Fournisseurs (id_fournisseur, nom_fournisseur, pays) VALUES
(1,'ABC Electronics','Chine'),
(2,'MeublesPlus','France'),
(3,'FashionCo','Italie'),
(4,'TechWorld','USA'),
(5,'StyleHouse','Espagne'),
(6,'GadgetPro','Japon'),
(7,'HomeDecor','Allemagne'),
(8,'AccessoryHub','Turquie'),
(9,'SmartTech','Corée'),
(10,'TrendyClothes','Portugal');


-- ++++++++++++++++++++++ Exercice 1 :+++++++++++++++++++++++++++ SELECT de base

-- 1. Affiche tous les clients
SELECT * FROM Clients;

-- 2. Affiche le nom et la ville de tous les clients
SELECT nom, ville FROM Clients;

-- 3. Affiche les produits dont le prix est supérieur à 500
SELECT * FROM Produits WHERE prix > 500;

-- 4. Affiche les clients dont l’âge est inférieur à 30
SELECT * FROM Clients WHERE age < 30;

-- 5. Affiche les produits triés par prix décroissant
SELECT * FROM Produits ORDER BY prix DESC;

-- 6. Affiche les clients triés par nom croissant
SELECT * FROM Clients ORDER BY nom ASC;

-- 7. Compte le nombre total de clients
SELECT COUNT(*) AS nb_clients FROM Clients;

-- 8. Trouve le client le plus âgé
SELECT * FROM Clients ORDER BY age DESC LIMIT 1;

-- 9. Affiche les villes distinctes des clients
SELECT DISTINCT ville FROM Clients;

-- 10. Affiche le prix moyen des produits
SELECT AVG(prix) AS prix_moyen FROM Produits;



-- +++++++++++++++++++++++++++++++++++++++++++++++++++++++++Exercice 2 : +++++++++++++++++++++++++++++++Conditions et filtres

-- 1. Produits dont le prix est compris entre 100 et 500
SELECT * FROM Produits WHERE prix BETWEEN 100 AND 500;

-- 2. Clients qui habitent à Casablanca ou Rabat
SELECT * FROM Clients WHERE ville IN ('Casablanca', 'Rabat');

-- 3. Produits sauf ceux de la catégorie "Vêtements"
SELECT * FROM Produits WHERE categorie <> 'Vêtements';

-- 4. Clients âgés de plus de 25 ans et habitant à Marrakech
SELECT * FROM Clients WHERE age > 25 AND ville = 'Marrakech';

-- 5. Clients dont le nom commence par "A"
SELECT * FROM Clients WHERE nom LIKE 'A%';

-- 6. Produits dont le nom contient "e"
SELECT * FROM Produits WHERE nom_produit LIKE '%e%';

-- 7. Produits dont le prix n’est pas égal à 200
SELECT * FROM Produits WHERE prix <> 200;

-- 8. Compte combien de clients sont de Tanger
SELECT COUNT(*) AS nb_clients_tanger FROM Clients WHERE ville = 'Tanger';

-- 9. Vérifie s’il existe un client qui a 40 ans
SELECT EXISTS(SELECT 1 FROM Clients WHERE age = 40) AS existe_client_40;

-- 10. Produits dont la catégorie est "Accessoires" ou "Meubles"
SELECT * FROM Produits WHERE categorie IN ('Accessoires', 'Meubles');



-- +++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++Exercice 3 :+++++++++++++++++++++++++++++++++++++++++++++++++++++++++ Jointures

-- 1. Nom des clients avec les produits commandés
SELECT c.nom, p.nom_produit
FROM Commandes co
JOIN Clients c ON co.id_client = c.id_client
JOIN Produits p ON co.id_produit = p.id_produit;

-- 2. Toutes les commandes avec nom du client et produit
SELECT co.id_commande, c.nom, p.nom_produit, co.quantite, co.date_commande
FROM Commandes co
JOIN Clients c ON co.id_client = c.id_client
JOIN Produits p ON co.id_produit = p.id_produit;

-- 3. Clients qui ont commandé des produits "Electronique"
SELECT DISTINCT c.nom
FROM Clients c
JOIN Commandes co ON c.id_client = co.id_client
JOIN Produits p ON co.id_produit = p.id_produit
WHERE p.categorie = 'Electronique';

-- 4. Produits commandés par "Adam"
SELECT DISTINCT p.nom_produit
FROM Produits p
JOIN Commandes co ON p.id_produit = co.id_produit
JOIN Clients c ON co.id_client = c.id_client
WHERE c.nom = 'Adam';

-- 5. Nombre de produits commandés par chaque client
SELECT c.nom, COUNT(co.id_commande) AS nb_commandes
FROM Clients c
LEFT JOIN Commandes co ON c.id_client = co.id_client
GROUP BY c.nom;

-- 6. Clients sans commande
SELECT c.nom
FROM Clients c
LEFT JOIN Commandes co ON c.id_client = co.id_client
WHERE co.id_commande IS NULL;

-- 7. Produits jamais commandés
SELECT p.nom_produit
FROM Produits p
LEFT JOIN Commandes co ON p.id_produit = co.id_produit
WHERE co.id_commande IS NULL;

-- 8. Quantité totale commandée par produit
SELECT p.nom_produit, SUM(co.quantite) AS total
FROM Produits p
LEFT JOIN Commandes co ON p.id_produit = co.id_produit
GROUP BY p.nom_produit;

-- 9. Total des commandes pour "Sara"
SELECT c.nom, SUM(co.quantite) AS total
FROM Clients c
JOIN Commandes co ON c.id_client = co.id_client
WHERE c.nom = 'Sara'
GROUP BY c.nom;

-- 10. Tous les clients avec nombre de commandes (y compris 0)
SELECT c.nom, COUNT(co.id_commande) AS nb_commandes
FROM Clients c
LEFT JOIN Commandes co ON c.id_client = co.id_client
GROUP BY c.nom;



-- +++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++Exercice 4 :+++++++++++++++++++++++++++++++++++++++++++ Agrégation (GROUP BY, HAVING)

-- 1. Nombre de clients par ville
SELECT ville, COUNT(*) AS nb_clients
FROM Clients
GROUP BY ville;

-- 2. Âge moyen des clients
SELECT AVG(age) AS age_moyen FROM Clients;

-- 3. Prix min et max des produits
SELECT MIN(prix) AS prix_min, MAX(prix) AS prix_max FROM Produits;

-- 4. Nombre de produits par catégorie
SELECT categorie, COUNT(*) AS nb_produits
FROM Produits
GROUP BY categorie;

-- 5. Villes avec plus de 2 clients
SELECT ville, COUNT(*) AS nb_clients
FROM Clients
GROUP BY ville
HAVING COUNT(*) > 2;

-- 6. Clients avec plus d’une commande
SELECT c.nom, COUNT(co.id_commande) AS nb_commandes
FROM Clients c
JOIN Commandes co ON c.id_client = co.id_client
GROUP BY c.nom
HAVING COUNT(co.id_commande) > 1;

-- 7. Total des quantités commandées par produit
SELECT p.nom_produit, SUM(co.quantite) AS total
FROM Produits p
JOIN Commandes co ON p.id_produit = co.id_produit
GROUP BY p.nom_produit;

-- 8. Produit le plus commandé
SELECT p.nom_produit, SUM(co.quantite) AS total
FROM Produits p
JOIN Commandes co ON p.id_produit = co.id_produit
GROUP BY p.nom_produit
ORDER BY total DESC
LIMIT 1;

-- 9. Catégorie avec le plus de produits
SELECT categorie, COUNT(*) AS nb
FROM Produits
GROUP BY categorie
ORDER BY nb DESC
LIMIT 1;

-- 10. Clients dont le total commandé > 3 articles
SELECT c.nom, SUM(co.quantite) AS total
FROM Clients c
JOIN Commandes co ON c.id_client = co.id_client
GROUP BY c.nom
HAVING SUM(co.quantite) > 3;



-- ++++++++++++++++++++++++++++++++++++++++++++++++ Exercice 5 :++++++++++++++++++++++++++++++++++++++ Sous-requêtes

-- 1. Clients plus âgés que l’âge moyen
SELECT nom, age
FROM Clients
WHERE age > (SELECT AVG(age) FROM Clients);

-- 2. Produits commandés par "Adam"
SELECT DISTINCT p.nom_produit
FROM Produits p
WHERE p.id_produit IN (
  SELECT co.id_produit
  FROM Commandes co
  JOIN Clients c ON co.id_client = c.id_client
  WHERE c.nom = 'Adam'
);

-- 3. Clients ayant commandé des "Vêtements"
SELECT DISTINCT c.nom
FROM Clients c
WHERE c.id_client IN (
  SELECT co.id_client
  FROM Commandes co
  JOIN Produits p ON co.id_produit = p.id_produit
  WHERE p.categorie = 'Vêtements'
);

-- 4. Produits jamais commandés
SELECT nom_produit
FROM Produits
WHERE id_produit NOT IN (SELECT id_produit FROM Commandes);

-- 5. Client qui a commandé le plus de produits
SELECT c.nom, SUM(co.quantite) AS total
FROM Clients c
JOIN Commandes co ON c.id_client = co.id_client
GROUP BY c.nom
ORDER BY total DESC
LIMIT 1;

-- 6. Produits plus chers que le prix moyen
SELECT nom_produit, prix
FROM Produits
WHERE prix > (SELECT AVG(prix) FROM Produits);

-- 7. Clients sans produits électroniques
SELECT nom
FROM Clients
WHERE id_client NOT IN (
  SELECT DISTINCT co.id_client
  FROM Commandes co
  JOIN Produits p ON co.id_produit = p.id_produit
  WHERE p.categorie = 'Electronique'
);

-- 8. Commandes après le 15 janvier 2025
SELECT * FROM Commandes WHERE date_commande > '2025-01-15';

-- 9. Produits moins chers que la moyenne des "Meubles"
SELECT nom_produit, prix
FROM Produits
WHERE prix < (
  SELECT AVG(prix) FROM Produits WHERE categorie = 'Meubles'
);

-- 10. Clients dont le total commandé > 2 articles
SELECT c.nom, SUM(co.quantite) AS total
FROM Clients c
JOIN Commandes co ON c.id_client = co.id_client
GROUP BY c.nom
HAVING SUM(co.quantite) > 2;

