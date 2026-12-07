USE mediatheque_plus;

-- ----------------------------------------------------------------------------
-- Catégories d'adhérents
-- ----------------------------------------------------------------------------
INSERT INTO categorie_adherent (id_categorie_adherent, libelle, quota_emprunts, duree_pret_jours, renouvellement_max) VALUES
(1, 'Enfant',   3, 14, 1),
(2, 'Adulte',   5, 21, 2),
(3, 'Etudiant', 4, 21, 1);

-- ----------------------------------------------------------------------------
-- Agences (3 agences)
-- ----------------------------------------------------------------------------
INSERT INTO agence (id_agence, nom, ville, adresse, num_tel) VALUES
(1, 'Médiathèque Centre',      'Montpellier',     '12 rue de la Loge',         '04 67 00 00 01'),
(2, 'Médiathèque Antigone',    'Montpellier',     '5 avenue Jean Mermoz',      '04 67 00 00 02'),
(3, 'Médiathèque Castelnau',   'Castelnau-le-Lez','8 place de la République',  '04 67 00 00 03');

-- ----------------------------------------------------------------------------
-- Employés (un par profil de sécurité + agents par agence)
-- ----------------------------------------------------------------------------
INSERT INTO employe (id_employe, id_agence, nom, prenom, email, fonction) VALUES
(1, 1,    'Martin', 'Claire',  'claire.martin@mediatheque.test', 'Responsable d''agence'),
(2, 1,    'Bernard','Hugo',    'hugo.bernard@mediatheque.test',  'Agent de prêt'),
(3, 2,    'Lopez',  'Sofia',   'sofia.lopez@mediatheque.test',   'Agent de prêt'),
(4, 3,    'Benali', 'Karim',   'karim.benali@mediatheque.test',  'Agent de prêt'),
(5, 2,    'Petit',  'Julie',   'julie.petit@mediatheque.test',   'Responsable d''agence'),
(6, NULL, 'Roux',   'Thomas',  'thomas.roux@mediatheque.test',   'Administrateur technique'),
(7, NULL, 'Faure',  'Emma',    'emma.faure@mediatheque.test',    'Analyste');

-- ----------------------------------------------------------------------------
-- Adhérents (adhérent 8 inactif, adhérent 10 sans aucun emprunt)
-- ----------------------------------------------------------------------------
INSERT INTO adherent (id_adherent, id_categorie_adherent, nom, prenom, email, num_tel, adresse, date_inscription, statut_actif) VALUES
(1,  2, 'Dumas',   'Marylou',     'marylou.dumast@example.test',     '06 00 00 00 01', '3 rue des Lilas, Montpellier',      '2024-09-10', TRUE),
(2,  2, 'Wierez',   'Mylo',  'mylo.wierez@example.test',  '06 00 00 00 02', '14 rue du Four, Montpellier',       '2025-01-15', TRUE),
(3,  3, 'Andries',   'Alexis', 'alexis.andries@example.test', '06 00 00 00 03', '27 avenue de Lodève, Montpellier',  '2025-09-20', TRUE),
(4,  3, 'Lefèvre',  'Nathan',  'nathan.lefevre@example.test', NULL,             '9 rue Foch, Montpellier',            '2026-02-03', TRUE),
(5,  1, 'Rousseau', 'Inès',    'ines.rousseau@example.test',  NULL,             '21 rue Saint-Guilhem, Montpellier',  '2024-11-05', TRUE),
(6,  1, 'Fournier', 'Lucas',   'lucas.fournier@example.test', NULL,             '6 impasse des Pins, Castelnau-le-Lez','2025-03-12', TRUE),
(7,  2, 'Girard',   'Emma',    'emma.girard@example.test',    '06 00 00 00 07', '18 rue de la Pompignane, Montpellier','2023-06-18', TRUE),
(8,  2, 'Bonnet',   'Noah',    'noah.bonnet@example.test',    '06 00 00 00 08', '2 rue de l''Aiguillerie, Montpellier','2022-04-02', FALSE),
(9,  3, 'Mercier',  'Chloé',   'chloe.mercier@example.test',  '06 00 00 00 09', '30 boulevard du Jeu de Paume, Montpellier','2026-09-01', TRUE),
(10, 2, 'Lambert',  'Paul',    'paul.lambert@example.test',   '06 00 00 00 10', '11 rue Marioge, Castelnau-le-Lez', '2026-11-20', TRUE);

-- ----------------------------------------------------------------------------
-- Auteurs
-- ----------------------------------------------------------------------------
INSERT INTO auteur (id_auteur, nom, prenom) VALUES
(1, 'Hugo',            'Victor'),
(2, 'Camus',           'Albert'),
(3, 'Rowling',         'J.K.'),
(4, 'Goscinny',        'René'),
(5, 'Uderzo',          'Albert'),
(6, 'Tolkien',         'J.R.R.'),
(7, 'Herbert',         'Frank'),
(8, 'de Saint-Exupéry',   'Antoine');


-- ----------------------------------------------------------------------------
-- Catégories d'oeuvres
-- ----------------------------------------------------------------------------
INSERT INTO categorie_oeuvre (id_categorie, nom) VALUES
(1, 'Roman'),
(2, 'Science-fiction'),
(3, 'Fantasy'),
(4, 'Bande dessinée'),
(5, 'Jeunesse'),
(6, 'Classique'),
(7, 'Romance');

-- ----------------------------------------------------------------------------
-- Oeuvres (7 = La Peste : exemplaires jamais empruntés ; 8 = Notre-Dame : aucun exemplaire)
-- ----------------------------------------------------------------------------
INSERT INTO oeuvre (id_oeuvre, titre, annee_creation, resume) VALUES
(1, 'Les Misérables',                         1862, 'Fresque sociale autour de Jean Valjean dans la France du XIXe siècle.'),
(2, 'L''Étranger',                            1942, 'Roman sur l''absurde et l''indifférence, narré par Meursault.'),
(3, 'Harry Potter à l''école des sorciers',   1997, 'Un jeune orphelin découvre qu''il est sorcier.'),
(4, 'Astérix le Gaulois',                     1961, 'Premier album des aventures du village gaulois.'),
(5, 'Le Seigneur des anneaux',                1954, 'Quête pour détruire l''Anneau unique.'),
(6, 'Dune',                                   1965, 'Intrigues politiques et écologiques sur la planète Arrakis.'),
(7, 'La Peste',                               1947, 'Une épidémie frappe la ville d''Oran.'),
(8, 'Notre-Dame de Paris',                    1831, 'Roman historique autour d''Esmeralda et de Quasimodo.'),
(9, 'Le Petit Prince',                        1943, 'Conte poétique d''un prince venu d''une autre planète.');

INSERT INTO ecrire (id_oeuvre, id_auteur) VALUES
(1,1),(2,2),(3,3),(4,4),(4,5),(5,6),(6,7),(7,2),(8,1),(9,8);

INSERT INTO classer (id_oeuvre, id_categorie) VALUES
(1,1),(1,6),
(2,1),(2,6),
(3,3),(3,5),
(4,4),(4,5),
(5,3),(5,1),
(6,2),(6,1),
(7,1),(7,6),
(8,1),(8,6),
(9,5),(9,6);

-- ----------------------------------------------------------------------------
-- Éditions (oeuvre 5 : 2 éditions ; oeuvre 8 : une édition sans exemplaire)
-- ----------------------------------------------------------------------------
INSERT INTO edition (id_edition, id_oeuvre, isbn, editeur, annee_publication, langue) VALUES
(1,  1, '978-2-00-000001-1', 'Gallimard',          2012, 'fr'),
(2,  2, '978-2-00-000002-2', 'Gallimard',          1972, 'fr'),
(3,  3, '978-2-00-000003-3', 'Gallimard Jeunesse', 1998, 'fr'),
(4,  4, '978-2-00-000004-4', 'Hachette',           2005, 'fr'),
(5,  5, '978-2-00-000005-5', 'Christian Bourgois', 1992, 'fr'),
(6,  5, '978-0-00-000006-6', 'HarperCollins',      2005, 'en'),
(7,  6, '978-2-00-000007-7', 'Pocket',             2008, 'fr'),
(8,  7, '978-2-00-000008-8', 'Gallimard',          1972, 'fr'),
(9,  8, '978-2-00-000009-9', 'Hachette',           2010, 'fr'),
(10, 9, '978-2-00-000010-0', 'Gallimard',          1999, 'fr');

-- ----------------------------------------------------------------------------
-- Exemplaires (statuts alignés sur les prêts actifs ci-dessous)
--   emprunte     : 1, 4, 7, 9, 11  (= 5 prêts actifs)
--   en_transfert : 6 (transfert 1 en cours)
--   en_maintenance : 16
-- L'exemplaire 10 est rattaché à l'agence 1 car son transfert 2 est terminé.
-- ----------------------------------------------------------------------------
INSERT INTO exemplaire (id_exemplaire, id_edition, id_agence, code_barres, statut, date_acquisition) VALUES
(1,  1,  1, 'CB-0001', 'emprunte',       '2020-03-15'),
(2,  1,  2, 'CB-0002', 'disponible',     '2020-03-15'),
(3,  2,  1, 'CB-0003', 'disponible',     '2019-05-20'),
(4,  3,  1, 'CB-0004', 'emprunte',       '2021-01-10'),
(5,  3,  2, 'CB-0005', 'disponible',     '2021-01-10'),
(6,  3,  3, 'CB-0006', 'en_transfert',   '2022-02-14'),
(7,  4,  2, 'CB-0007', 'emprunte',       '2022-06-01'),
(8,  4,  3, 'CB-0008', 'disponible',     '2022-06-01'),
(9,  5,  1, 'CB-0009', 'emprunte',       '2018-09-12'),
(10, 6,  1, 'CB-0010', 'disponible',     '2018-09-12'),
(11, 7,  1, 'CB-0011', 'emprunte',       '2023-04-03'),
(12, 7,  3, 'CB-0012', 'disponible',     '2023-04-03'),
(13, 8,  1, 'CB-0013', 'disponible',     '2019-11-25'),
(14, 8,  3, 'CB-0014', 'disponible',     '2019-11-25'),
(15, 10, 2, 'CB-0015', 'disponible',     '2024-02-08'),
(16, 10, 1, 'CB-0016', 'en_maintenance', '2024-02-08');

-- ----------------------------------------------------------------------------
-- Réservations
--   Oeuvre 5 (Seigneur) : 1 (Paul) puis 2 (Camille)
--   Oeuvre 3 (Harry Potter) : même date/heure -> départage par id : 3 (Lucas) avant 4 (Emma)
--   5 = annulée, 6 = expirée, 7 = honorée (correspond à l'emprunt 9) : ne bloquent pas la file
-- ----------------------------------------------------------------------------
INSERT INTO reservation (id_reservation, id_adherent, id_oeuvre, date_reservation, statut) VALUES
(1, 10, 5, '2026-11-26 10:00:00', 'en_attente'),
(2,  3, 5, '2026-11-27 09:00:00', 'en_attente'),
(3,  6, 3, '2026-11-27 09:00:00', 'en_attente'),
(4,  7, 3, '2026-11-27 09:00:00', 'en_attente'),
(5,  1, 9, '2026-11-20 15:30:00', 'annulee'),
(6,  4, 1, '2026-11-10 11:00:00', 'expiree'),
(7,  2, 6, '2026-10-01 10:00:00', 'honoree');

-- ----------------------------------------------------------------------------
-- Transferts : 1 en cours, 1 terminé, 1 planifié, 1 annulé
-- ----------------------------------------------------------------------------
INSERT INTO transfert (id_transfert, id_exemplaire, id_agence_source, id_agence_destination, date_depart, date_arrivee, statut) VALUES
(1,  6, 3, 1, '2026-11-28 09:00:00', NULL,                  'en_cours'),
(2, 10, 2, 1, '2026-10-25 09:00:00', '2026-10-27 15:00:00', 'termine'),
(3, 13, 1, 2, '2026-12-03 09:00:00', NULL,                  'planifie'),
(4, 14, 3, 2, '2026-11-10 09:00:00', NULL,                  'annule');

-- ----------------------------------------------------------------------------
-- Emprunts
--   ids 1 à 22 : prêts clôturés (date_retour renseignée)
--   ids 23 à 27 : prêts actifs (date_retour NULL)
-- Retards : emprunts 2, 5, 7, 9, 20 (retours tardifs) ; actif en retard : 23
-- Colonnes : id, exemplaire, adhérent, employé prêt, employé retour, emprunt, butoire, retour
-- ----------------------------------------------------------------------------
INSERT INTO emprunt (id_emprunt, id_exemplaire, id_adherent, id_employe_pret, id_employe_retour, date_emprunt, date_butoire, date_retour) VALUES
-- clôturés
(1,   1, 1, 2, 2, '2026-08-05 10:00:00', '2026-08-26 10:00:00', '2026-08-20 14:00:00'),
(2,   3, 2, 2, 1, '2026-08-12 11:00:00', '2026-09-02 11:00:00', '2026-09-10 16:00:00'),
(3,   5, 5, 3, 3, '2026-08-18 15:00:00', '2026-09-01 15:00:00', '2026-08-30 10:00:00'),
(4,   7, 3, 3, 3, '2026-09-03 09:30:00', '2026-09-24 09:30:00', '2026-09-20 17:00:00'),
(5,   9, 1, 2, 2, '2026-09-08 10:15:00', '2026-09-29 10:15:00', '2026-10-05 11:00:00'),
(6,   2, 7, 3, 3, '2026-09-15 14:00:00', '2026-10-06 14:00:00', '2026-10-02 12:00:00'),
(7,  10, 4, 3, 3, '2026-09-22 16:00:00', '2026-10-13 16:00:00', '2026-10-20 10:00:00'),
(8,   8, 9, 4, 4, '2026-10-01 10:00:00', '2026-10-22 10:00:00', '2026-10-18 15:00:00'),
(9,  12, 2, 4, 4, '2026-10-06 11:30:00', '2026-10-27 11:30:00', '2026-10-30 09:00:00'),
(10, 15, 6, 3, 3, '2026-10-10 14:00:00', '2026-10-24 14:00:00', '2026-10-22 16:00:00'),
(11,  2, 1, 3, 3, '2026-10-14 10:00:00', '2026-11-04 10:00:00', '2026-11-03 11:00:00'),
(12,  3, 7, 2, 2, '2026-10-20 15:00:00', '2026-11-10 15:00:00', '2026-11-08 10:00:00'),
(13,  4, 5, 2, 2, '2026-09-25 10:00:00', '2026-10-09 10:00:00', '2026-10-08 11:00:00'),
(14,  5, 6, 3, 3, '2026-10-12 15:00:00', '2026-10-26 15:00:00', '2026-10-25 14:00:00'),
(15,  4, 5, 2, 2, '2026-10-15 10:00:00', '2026-10-29 10:00:00', '2026-10-28 16:00:00'),
(16,  8, 5, 4, 4, '2026-11-04 10:00:00', '2026-11-18 10:00:00', '2026-11-12 11:00:00'),
(17,  6, 3, 4, 4, '2026-09-10 10:00:00', '2026-10-01 10:00:00', '2026-09-28 12:00:00'),
(18, 12, 9, 4, 4, '2026-11-06 10:00:00', '2026-11-27 10:00:00', '2026-11-19 10:00:00'),
(19,  2, 3, 3, 3, '2026-11-12 11:00:00', '2026-12-03 11:00:00', '2026-11-24 15:00:00'),
(20, 15, 1, 3, 3, '2026-11-08 10:00:00', '2026-11-29 10:00:00', '2026-12-01 10:00:00'),
(21, 11, 8, 2, 2, '2026-07-10 10:00:00', '2026-07-31 10:00:00', '2026-07-28 10:00:00'),
(22, 15, 7, 3, 3, '2026-07-15 10:00:00', '2026-08-05 10:00:00', '2026-08-01 10:00:00'),
-- actifs
(23,  4, 4, 2, NULL, '2026-11-02 09:00:00', '2026-11-23 09:00:00', NULL),  -- en retard
(24,  7, 1, 3, NULL, '2026-11-20 14:00:00', '2026-12-11 14:00:00', NULL),
(25, 11, 7, 2, NULL, '2026-11-25 11:00:00', '2026-12-16 11:00:00', NULL),
(26,  9, 2, 2, NULL, '2026-11-15 10:00:00', '2026-12-06 10:00:00', NULL),
(27,  1, 9, 2, NULL, '2026-11-18 16:00:00', '2026-12-09 16:00:00', NULL);

-- ----------------------------------------------------------------------------
-- Pénalités (une par retour tardif ; 0,20 EUR / jour)
-- ----------------------------------------------------------------------------
INSERT INTO penalite (id_penalite, id_emprunt, jours_retard, montant, statut, date_penalite) VALUES
(1,  2, 8, 1.60, 'payee',      '2026-09-10 16:00:00'),
(2,  5, 6, 1.20, 'payee',      '2026-10-05 11:00:00'),
(3,  7, 7, 1.40, 'annulee',    '2026-10-20 10:00:00'),
(4,  9, 3, 0.60, 'en_attente', '2026-10-30 09:00:00'),
(5, 20, 2, 0.40, 'en_attente', '2026-12-01 10:00:00');

