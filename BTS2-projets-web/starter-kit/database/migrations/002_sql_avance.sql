INSERT INTO equipment (name, status) VALUES
('Imprimante 3D', 'AVAILABLE'),
('Ordinateur portable', 'AVAILABLE'),
('Vidéoprojecteur', 'MAINTENANCE');


CREATE TABLE UTILISATEUR_1(
   id_utilisateur INT,
   nom VARCHAR(50),
   email VARCHAR(50),
   mot_de_passe VARCHAR(50),
   role VARCHAR(50),
   PRIMARY KEY(id_utilisateur)
);

CREATE TABLE ACTIVITE_1(
   id_activite INT,
   titre VARCHAR(50),
   lieu VARCHAR(50),
   debut DATETIME,
   fin DATETIME,
   PRIMARY KEY(id_activite)
);

CREATE TABLE INCIDENT(
   id_incident INT,
   gravite VARCHAR(50),
   statut VARCHAR(50),
   date_creation DATETIME,
   date_accuse DATETIME,
   date_resolution DATETIME,
   titre VARCHAR(50),
   description VARCHAR(50),
   est_bloquant VARCHAR(50),
   id_utilisateur INT,
   id_utilisateur_1 INT,
   id_utilisateur_2 INT NOT NULL,
   id_activite INT NOT NULL,
   PRIMARY KEY(id_incident),
   FOREIGN KEY(id_utilisateur) REFERENCES UTILISATEUR_1(id_utilisateur),
   FOREIGN KEY(id_utilisateur_1) REFERENCES UTILISATEUR_1(id_utilisateur),
   FOREIGN KEY(id_utilisateur_2) REFERENCES UTILISATEUR_1(id_utilisateur),
   FOREIGN KEY(id_activite) REFERENCES ACTIVITE_1(id_activite)
);

CREATE TABLE HISTORIQUE_ACTIVITE(
   id_historique INT,
   date_changement DATETIME,
   type_changement VARCHAR(50),
   ancienne_valeur VARCHAR(50),
   nouvelle_valeur VARCHAR(50),
   id_utilisateur INT NOT NULL,
   id_activite INT NOT NULL,
   PRIMARY KEY(id_historique),
   FOREIGN KEY(id_utilisateur) REFERENCES UTILISATEUR_1(id_utilisateur),
   FOREIGN KEY(id_activite) REFERENCES ACTIVITE_1(id_activite)
);
