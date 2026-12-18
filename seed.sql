-- Insérer au moins 4 clients.
INSERT INTO Clients (userName, last_name, first_name, email)
VALUES (
        'medbouhadi',
        'Bouhadi',
        'Mohamed',
        'medbouhadi03@gmail.com'
    ),
    (
        'assouma12',
        'Assouma',
        'Elhoucine',
        'assouma12@gmail.com'
    ),
    (
        'zakibensaid',
        'Bensaid',
        'Zakaria',
        'zaki03@gmail.com'
    ),
    (
        'moudnib45',
        'Elmoudnib',
        'Saad',
        'saad555@gmail.com'
    ),
    ('doha07', 'Qarqach', 'Doha', 'doha03@gmail.com');
-- Insérer au moins 3 cartes de fidélité.
INSERT INTO Loyalty_Cards (card_number, creation_date, client_id)
VALUES ('0011223344', '2026-01-12', 1),
    ('0066993344', '2026-01-12', 2),
    ('0011000044', '2026-01-12', 3);
-- Insérer au moins 6 commandes.
INSERT INTO Commands (command_date, amount, client_id)
VALUES ('2026-01-12', 452.00, 1),
    ('2026-01-13', 45.00, 4),
    ('2026-01-14', 100.00, 2),
    ('2026-01-15', 700.00, 3),
    ('2026-01-16', 72.00, 3),
    ('2026-01-17', 1000.00, 1);