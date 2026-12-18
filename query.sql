-- 1. Lister tous les clients.
SELECT first_name,
    last_name,
    email
FROM Clients;
-- 2. Lister les commandes d'au moins 100 MAD par montant décroissant.
SELECT command_date,
    amount
FROM Commands
WHERE amount >= 100
ORDER BY amount DESC;
-- 3. Lister les clients qui ont une carte de fidélité.
SELECT last_name,
    first_name,
    card_number
FROM Clients
    INNER JOIN Loyalty_Cards ON Clients.client_id = Loyalty_Cards.client_id;
-- 4. Compter les commandes de chaque client, y compris les clients sans commande.
SELECT Clients.last_name,
    Clients.first_name,
    COUNT(Commands.command_id) AS order_count
FROM Clients
    LEFT JOIN Commands ON Clients.client_id = Commands.client_id
GROUP BY Clients.client_id,
    Clients.last_name,
    Clients.first_name;
-- 5. Calculer le montant total des commandes.
SELECT SUM(amount) AS total_amount
FROM Commands;
-- 6. Trouver le montant de la commande la plus chère.
SELECT MAX(amount) AS expensive_amount
FROM Commands;
-- 7. Lister les clients ayant au moins deux commandes par nombre de commandes décroissant.

-- 8a. Insérer une commande de 120 MAD pour un client existant.
INSERT INTO Commands (command_date, amount, client_id)
VALUES (CURDATE(), 120.00, 1);
SET @command_id = LAST_INSERT_ID();
-- 8b. Modifier le montant de cette commande à 150 MAD.
UPDATE Commands
SET amount = 150.00
WHERE command_id = @command_id;
-- 8c. Supprimer cette même commande.
DELETE FROM Commands
WHERE command_id = @command_id;