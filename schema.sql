create database kari_location;
 use kari_location;

-- 1. Table client
CREATE TABLE client (
    id_client VARCHAR(5) NOT NULL PRIMARY KEY,
    nom VARCHAR(30) NOT NULL,
    prenom VARCHAR(30)NOT NULL,
    email VARCHAR(60),
    tele VARCHAR(10) UNIQUE NOT NULL,
    ville VARCHAR(20),
    date_permis DATE,
    source VARCHAR(20) NOT NULL,
    remarque VARCHAR(40)
);

-- 2. Table vehicules
CREATE TABLE vehicules (
    matricule VARCHAR(30) NOT NULL PRIMARY KEY,
    marque VARCHAR(30),
    modele VARCHAR(20),
    annee YEAR,
    carburant VARCHAR(20),
    couleur VARCHAR(20),
    prix_jour_centimes INT NOT NULL,
    kilometrage INT,

    CONSTRAINT chk_prix_vehicule
    CHECK (prix_jour_centimes BETWEEN 20000 AND 80000)
);

-- 3. Table reservation
CREATE TABLE reservation (
    ref_reservation VARCHAR(10) NOT NULL PRIMARY KEY,
    tele VARCHAR(10) NOT NULL,
    matricule VARCHAR(30) NOT NULL,
    date_debut DATE NOT NULL,
    date_fin DATE NOT NULL,
    prix_jour_centimes INT NOT NULL,
    caution_centimes INT NOT NULL,
    statut VARCHAR(20) NOT NULL DEFAULT 'en_attente',
    note VARCHAR(100),

    CONSTRAINT fk_client_tel
    FOREIGN KEY (tele) REFERENCES client(tele),

    CONSTRAINT fk_matricule_vehicules
    FOREIGN KEY (matricule) REFERENCES vehicules(matricule),

    CONSTRAINT chk_dates
    CHECK (date_fin > date_debut),

    CONSTRAINT chk_prix_reservation
    CHECK (prix_jour_centimes BETWEEN 20000 AND 80000),

    CONSTRAINT chk_caution
    CHECK (caution_centimes BETWEEN 0 AND 500000),

    CONSTRAINT chk_statut
    CHECK (statut IN ('en_attente', 'confirmee', 'en_cours', 'terminee', 'annulee')),

    CONSTRAINT uq_tele_date_debut
    UNIQUE (tele, date_debut)
);

-- 4. Table entretien
CREATE TABLE entretien (
    ref_entretien VARCHAR(5) NOT NULL PRIMARY KEY,
    matricule VARCHAR(30) NOT NULL,
    type VARCHAR(50) NOT NULL,
    date_prevue DATE NOT NULL,
    date_realisee DATE,
    cout_centimes INT NOT NULL,
    detail VARCHAR(100),

    CONSTRAINT fk_entretien_matricule
    FOREIGN KEY (matricule) REFERENCES vehicules(matricule),

    CONSTRAINT chk_cout_entretien
    CHECK (cout_centimes >= 0)
);

-- 5. Table paiment

CREATE TABLE paiment (
    ref_paiment VARCHAR(10) NOT NULL PRIMARY KEY,
    ref_reservation VARCHAR(10) NOT NULL,
    date_paiment DATE NOT NULL,
    montant INT NOT NULL,
    mode VARCHAR(20) NOT NULL,

    CONSTRAINT fk_ref_reservation
    FOREIGN KEY (ref_reservation)
    REFERENCES reservation(ref_reservation)
    ON DELETE CASCADE,

    CONSTRAINT chk_montant
    CHECK (montant > 0),

    CONSTRAINT chk_mode
    CHECK (mode IN ('especes', 'carte', 'virement'))
);




