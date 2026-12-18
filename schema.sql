-- Créer la base de données.
CREATE DATABASE IF NOT EXISTS shop_db;
USE shop_db;

-- Créer la table des clients.
CREATE TABLE Clients (
    client_id INT AUTO_INCREMENT PRIMARY KEY,
    userName VARCHAR(20) UNIQUE,
    last_name VARCHAR(100) NOT NULL,
    first_name VARCHAR(20) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE
);

-- Créer la table des cartes de fidélité.
CREATE TABLE Loyalty_Cards (
    card_id INT AUTO_INCREMENT PRIMARY KEY,
    card_number VARCHAR(20) NOT NULL UNIQUE,
    creation_date DATE NOT NULL,
    client_id INT NOT NULL UNIQUE,
    CONSTRAINT fk_loyalty_client
        FOREIGN KEY (client_id) REFERENCES Clients(client_id)
);

-- Créer la table des commandes.
CREATE TABLE Commands (
    command_id INT AUTO_INCREMENT PRIMARY KEY,
    command_date DATE NOT NULL,
    amount DECIMAL(10, 2) NOT NULL,
    client_id INT NOT NULL,
    CONSTRAINT fk_command_client
        FOREIGN KEY (client_id) REFERENCES Clients(client_id)
);