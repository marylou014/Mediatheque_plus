-- ============================================================================
-- Projet  : Médiathèque+
-- Script  : 01_structure.sql (création de la base, tables, contraintes, index)
-- SGBD    : MySQL 8.0.16+ (CHECK appliqués à partir de cette version)
-- ============================================================================

CREATE DATABASE IF NOT EXISTS mediatheque_plus CHARACTER SET utf8mb4;
USE mediatheque_plus;

-- Suppression dans l'ordre inverse des dépendances (enfants avant parents)
DROP TABLE IF EXISTS penalite;
DROP TABLE IF EXISTS emprunt;
DROP TABLE IF EXISTS transfert;
DROP TABLE IF EXISTS reservation;
DROP TABLE IF EXISTS exemplaire;
DROP TABLE IF EXISTS edition;
DROP TABLE IF EXISTS classer;
DROP TABLE IF EXISTS ecrire;
DROP TABLE IF EXISTS categorie_oeuvre;
DROP TABLE IF EXISTS auteur;
DROP TABLE IF EXISTS oeuvre;
DROP TABLE IF EXISTS employe;
DROP TABLE IF EXISTS agence;
DROP TABLE IF EXISTS adherent;
DROP TABLE IF EXISTS categorie_adherent;


-- ----------------------------------------------------------------------------
-- categorie_adherent
-- ----------------------------------------------------------------------------
CREATE TABLE categorie_adherent (
    id_categorie_adherent INT AUTO_INCREMENT,
    libelle VARCHAR(80) NOT NULL,
    quota_emprunts INT NOT NULL DEFAULT 5,
    duree_pret_jours INT NOT NULL DEFAULT 21,
    renouvellement_max TINYINT NOT NULL DEFAULT 1,
    PRIMARY KEY (id_categorie_adherent),
    CONSTRAINT uq_categorie_adherent_libelle UNIQUE (libelle),
    CONSTRAINT chk_categorie_quota CHECK (quota_emprunts > 0),
    CONSTRAINT chk_categorie_duree CHECK (duree_pret_jours > 0),
    CONSTRAINT chk_categorie_renouv CHECK (renouvellement_max >= 0)
);

-- ----------------------------------------------------------------------------
-- adherent
-- ----------------------------------------------------------------------------
CREATE TABLE adherent (
    id_adherent INT AUTO_INCREMENT,
    id_categorie_adherent INT NOT NULL,
    nom VARCHAR(100) NOT NULL,
    prenom VARCHAR(100) NOT NULL,
    email VARCHAR(180) NOT NULL,
    num_tel VARCHAR(25) NULL,
    adresse VARCHAR(255) NULL,
    date_inscription DATE NOT NULL,
    statut_actif BOOLEAN NOT NULL DEFAULT TRUE,
    PRIMARY KEY (id_adherent),
    CONSTRAINT uq_adherent_email UNIQUE (email),
    CONSTRAINT fk_adherent_categorie FOREIGN KEY (id_categorie_adherent)
        REFERENCES categorie_adherent (id_categorie_adherent)
);

CREATE INDEX idx_adherent_nom_prenom ON adherent (nom, prenom);

-- ----------------------------------------------------------------------------
-- agence
-- ----------------------------------------------------------------------------
CREATE TABLE agence (
    id_agence INT AUTO_INCREMENT,
    nom VARCHAR(120) NOT NULL,
    ville VARCHAR(100) NOT NULL,
    adresse VARCHAR(255) NOT NULL,
    num_tel VARCHAR(25) NULL,
    PRIMARY KEY (id_agence),
    CONSTRAINT uq_agence_nom UNIQUE (nom)
);

-- ----------------------------------------------------------------------------
-- employe (agence facultative : un employé peut ne pas être rattaché)
-- ----------------------------------------------------------------------------
CREATE TABLE employe (
    id_employe INT AUTO_INCREMENT,
    id_agence INT NULL,
    nom VARCHAR(100) NOT NULL,
    prenom VARCHAR(100) NOT NULL,
    email VARCHAR(180) NOT NULL,
    fonction VARCHAR(80) NOT NULL,
    PRIMARY KEY (id_employe),
    CONSTRAINT uq_employe_email UNIQUE (email),
    CONSTRAINT fk_employe_agence FOREIGN KEY (id_agence)
        REFERENCES agence (id_agence)
        ON DELETE SET NULL
);

-- ----------------------------------------------------------------------------
-- oeuvre
-- ----------------------------------------------------------------------------
CREATE TABLE oeuvre (
    id_oeuvre INT AUTO_INCREMENT,
    titre VARCHAR(200) NOT NULL,
    annee_creation SMALLINT NULL,
    resume TEXT NULL,
    PRIMARY KEY (id_oeuvre)
);

CREATE INDEX idx_oeuvre_titre ON oeuvre (titre);

-- ----------------------------------------------------------------------------
-- auteur
-- ----------------------------------------------------------------------------
CREATE TABLE auteur (
    id_auteur INT AUTO_INCREMENT,
    nom VARCHAR(100) NOT NULL,
    prenom VARCHAR(100) NULL,
    PRIMARY KEY (id_auteur)
);

CREATE INDEX idx_auteur_nom ON auteur (nom);

-- ----------------------------------------------------------------------------
-- categorie_oeuvre
-- ----------------------------------------------------------------------------
CREATE TABLE categorie_oeuvre (
    id_categorie INT AUTO_INCREMENT,
    nom VARCHAR(100) NOT NULL,
    PRIMARY KEY (id_categorie),
    CONSTRAINT uq_categorie_oeuvre_nom UNIQUE (nom)
);

-- ----------------------------------------------------------------------------
-- ecrire : association N-N oeuvre <-> auteur
-- ----------------------------------------------------------------------------
CREATE TABLE ecrire (
    id_oeuvre INT NOT NULL,
    id_auteur INT NOT NULL,
    PRIMARY KEY (id_oeuvre, id_auteur),
    CONSTRAINT fk_ecrire_oeuvre FOREIGN KEY (id_oeuvre)
        REFERENCES oeuvre (id_oeuvre)
        ON DELETE CASCADE,
    CONSTRAINT fk_ecrire_auteur FOREIGN KEY (id_auteur)
        REFERENCES auteur (id_auteur)
);

-- ----------------------------------------------------------------------------
-- classer : association N-N oeuvre <-> categorie_oeuvre
-- ----------------------------------------------------------------------------
CREATE TABLE classer (
    id_oeuvre INT NOT NULL,
    id_categorie INT NOT NULL,
    PRIMARY KEY (id_oeuvre, id_categorie),
    CONSTRAINT fk_classer_oeuvre FOREIGN KEY (id_oeuvre)
        REFERENCES oeuvre (id_oeuvre)
        ON DELETE CASCADE,
    CONSTRAINT fk_classer_categorie FOREIGN KEY (id_categorie)
        REFERENCES categorie_oeuvre (id_categorie)
);

-- ----------------------------------------------------------------------------
-- edition
-- ----------------------------------------------------------------------------
CREATE TABLE edition (
    id_edition INT AUTO_INCREMENT,
    id_oeuvre INT NOT NULL,
    isbn VARCHAR(20) NULL,
    editeur VARCHAR(120) NOT NULL,
    annee_publication SMALLINT NULL,
    langue VARCHAR(40) NOT NULL DEFAULT 'français',
    PRIMARY KEY (id_edition),
    CONSTRAINT uq_edition_isbn UNIQUE (isbn),
    CONSTRAINT fk_edition_oeuvre FOREIGN KEY (id_oeuvre)
        REFERENCES oeuvre (id_oeuvre)
);

-- ----------------------------------------------------------------------------
-- exemplaire
-- ----------------------------------------------------------------------------
CREATE TABLE exemplaire (
    id_exemplaire INT AUTO_INCREMENT,
    id_edition INT NOT NULL,
    id_agence INT NOT NULL,
    code_barres VARCHAR(64) NOT NULL,
    statut ENUM('disponible', 'emprunte', 'en_maintenance', 'en_transfert')
        NOT NULL DEFAULT 'disponible',
    date_acquisition DATE NOT NULL,
    PRIMARY KEY (id_exemplaire),
    CONSTRAINT uq_exemplaire_code_barres UNIQUE (code_barres),
    CONSTRAINT fk_exemplaire_edition FOREIGN KEY (id_edition)
        REFERENCES edition (id_edition),
    CONSTRAINT fk_exemplaire_agence FOREIGN KEY (id_agence)
        REFERENCES agence (id_agence)
);

CREATE INDEX idx_exemplaire_agence_statut ON exemplaire (id_agence, statut);

-- ----------------------------------------------------------------------------
-- reservation
-- ----------------------------------------------------------------------------
CREATE TABLE reservation (
    id_reservation INT AUTO_INCREMENT,
    id_adherent INT NOT NULL,
    id_oeuvre INT NOT NULL,
    date_reservation DATETIME NOT NULL,
    statut ENUM('en_attente', 'honoree', 'annulee', 'expiree')
        NOT NULL DEFAULT 'en_attente',
    PRIMARY KEY (id_reservation),
    CONSTRAINT fk_reservation_adherent FOREIGN KEY (id_adherent)
        REFERENCES adherent (id_adherent),
    CONSTRAINT fk_reservation_oeuvre FOREIGN KEY (id_oeuvre)
        REFERENCES oeuvre (id_oeuvre)
);

-- ----------------------------------------------------------------------------
-- transfert
-- ----------------------------------------------------------------------------
CREATE TABLE transfert (
    id_transfert INT AUTO_INCREMENT,
    id_exemplaire INT NOT NULL,
    id_agence_source INT NOT NULL,
    id_agence_destination INT NOT NULL,
    date_depart DATETIME NOT NULL,
    date_arrivee DATETIME NULL,
    statut ENUM('planifie', 'en_cours', 'termine', 'annule')
        NOT NULL DEFAULT 'en_cours',
    PRIMARY KEY (id_transfert),
    CONSTRAINT fk_transfert_exemplaire FOREIGN KEY (id_exemplaire)
        REFERENCES exemplaire (id_exemplaire),
    CONSTRAINT fk_transfert_agence_source FOREIGN KEY (id_agence_source)
        REFERENCES agence (id_agence),
    CONSTRAINT fk_transfert_agence_dest FOREIGN KEY (id_agence_destination)
        REFERENCES agence (id_agence),
    CONSTRAINT chk_transfert_agences_diff
        CHECK (id_agence_source <> id_agence_destination),
    CONSTRAINT chk_transfert_dates
        CHECK (date_arrivee IS NULL OR date_arrivee >= date_depart)
);

-- ----------------------------------------------------------------------------
-- emprunt (date_retour NULL = prêt actif)
-- ----------------------------------------------------------------------------
CREATE TABLE emprunt (
    id_emprunt INT AUTO_INCREMENT,
    id_exemplaire INT NOT NULL,
    id_adherent INT NOT NULL,
    id_employe_pret INT NOT NULL,
    id_employe_retour INT NULL,
    date_emprunt DATETIME NOT NULL,
    date_butoire DATETIME NOT NULL,
    date_retour DATETIME NULL,
    PRIMARY KEY (id_emprunt),
    CONSTRAINT fk_emprunt_exemplaire FOREIGN KEY (id_exemplaire)
        REFERENCES exemplaire (id_exemplaire),
    CONSTRAINT fk_emprunt_adherent FOREIGN KEY (id_adherent)
        REFERENCES adherent (id_adherent),
    CONSTRAINT fk_emprunt_employe_pret FOREIGN KEY (id_employe_pret)
        REFERENCES employe (id_employe),
    CONSTRAINT fk_emprunt_employe_retour FOREIGN KEY (id_employe_retour)
        REFERENCES employe (id_employe),
    CONSTRAINT chk_emprunt_butoire CHECK (date_butoire >= date_emprunt),
    CONSTRAINT chk_emprunt_retour
        CHECK (date_retour IS NULL OR date_retour >= date_emprunt)
);

CREATE INDEX idx_emprunt_date ON emprunt (date_emprunt);

-- ----------------------------------------------------------------------------
-- penalite (UNIQUE sur id_emprunt : une seule pénalité par emprunt)
-- ----------------------------------------------------------------------------
CREATE TABLE penalite (
    id_penalite INT AUTO_INCREMENT,
    id_emprunt INT NOT NULL,
    jours_retard INT NOT NULL,
    montant DECIMAL(8, 2) NOT NULL,
    statut ENUM('en_attente', 'payee', 'annulee') NOT NULL DEFAULT 'en_attente',
    date_penalite DATETIME NOT NULL,
    PRIMARY KEY (id_penalite),
    CONSTRAINT uq_penalite_emprunt UNIQUE (id_emprunt),
    CONSTRAINT fk_penalite_emprunt FOREIGN KEY (id_emprunt)
        REFERENCES emprunt (id_emprunt),
    CONSTRAINT chk_penalite_jours CHECK (jours_retard > 0),
    CONSTRAINT chk_penalite_montant CHECK (montant >= 0)
);
