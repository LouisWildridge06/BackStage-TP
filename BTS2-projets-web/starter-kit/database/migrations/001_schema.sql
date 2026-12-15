CREATE TABLE equipment (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    status VARCHAR(30) NOT NULL DEFAULT 'AVAILABLE',
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_equipment_status (status)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE UTILISATEUR(
   id_utilisateur INT,
   nom VARCHAR(50),
   email VARCHAR(50),
   mot_de_passe VARCHAR(50),
   role VARCHAR(50),
   prenom VARCHAR(50),
   est_actif VARCHAR(50),
   PRIMARY KEY(id_utilisateur)
);

CREATE TABLE EVENEMENT(
   id_evenement INT,
   titre VARCHAR(50),
   date_debut DATE,
   date_fin DATE,
   lieu VARCHAR(50),
   PRIMARY KEY(id_evenement)
);

CREATE TABLE COMPETENCE(
   id_competence INT,
   code VARCHAR(50),
   libelle VARCHAR(50),
   PRIMARY KEY(id_competence)
);

CREATE TABLE EQUIPEMENT(
   id_equipement INT,
   quantite_totale INT,
   nom VARCHAR(50),
   PRIMARY KEY(id_equipement)
);

CREATE TABLE ACTIVITE(
   id_activite INT,
   titre VARCHAR(50),
   type VARCHAR(50),
   lieu VARCHAR(50),
   debut DATETIME,
   fin DATETIME,
   effectif_min INT,
   statut_publication VARCHAR(50),
   statut_preparation VARCHAR(50),
   id_competence INT,
   id_evenement INT NOT NULL,
   id_utilisateur INT,
   id_utilisateur_1 INT,
   PRIMARY KEY(id_activite),
   FOREIGN KEY(id_competence) REFERENCES COMPETENCE(id_competence),
   FOREIGN KEY(id_evenement) REFERENCES EVENEMENT(id_evenement),
   FOREIGN KEY(id_utilisateur) REFERENCES UTILISATEUR(id_utilisateur),
   FOREIGN KEY(id_utilisateur_1) REFERENCES UTILISATEUR(id_utilisateur)
);

CREATE TABLE AFFECTER(
   id_utilisateur INT,
   id_activite INT,
   date_affectation DATETIME,
   PRIMARY KEY(id_utilisateur, id_activite),
   FOREIGN KEY(id_utilisateur) REFERENCES UTILISATEUR(id_utilisateur),
   FOREIGN KEY(id_activite) REFERENCES ACTIVITE(id_activite)
);

CREATE TABLE ALLOUER(
   id_activite INT,
   id_equipement INT,
   quantite INT,
   statut VARCHAR(50),
   PRIMARY KEY(id_activite, id_equipement),
   FOREIGN KEY(id_activite) REFERENCES ACTIVITE(id_activite),
   FOREIGN KEY(id_equipement) REFERENCES EQUIPEMENT(id_equipement)
);

CREATE TABLE POSSEDER(
   id_utilisateur INT,
   id_competence INT,
   PRIMARY KEY(id_utilisateur, id_competence),
   FOREIGN KEY(id_utilisateur) REFERENCES UTILISATEUR(id_utilisateur),
   FOREIGN KEY(id_competence) REFERENCES COMPETENCE(id_competence)
);
