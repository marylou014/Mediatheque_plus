USE mediatheque_plus;
-- Q1 
SELECT nom, prenom, email FROM adherent
ORDER BY nom, prenom; 

-- Q2 
SELECT nom, prenom, libelle AS categorie_adherent, quota_emprunts AS quota, duree_pret_jours 
FROM adherent a
JOIN categorie_adherent c ON c.id_categorie_adherent = a.id_categorie_adherent
ORDER BY a.nom;

-- Q3
SELECT statut, COUNT(*) AS nb_exemplaires
FROM exemplaire
GROUP BY statut
ORDER BY nb_exemplaires DESC;

-- Q4
SELECT id_emprunt, id_exemplaire, id_adherent, date_emprunt, date_retour, date_butoire
FROM emprunt
WHERE date_retour IS NULL
ORDER BY date_butoire;

-- Q5
SELECT o.titre, au.nom AS nom_auteur, au.prenom AS prenom_auteur
FROM oeuvre o
JOIN ecrire e ON e.id_oeuvre = o.id_oeuvre
JOIN auteur au ON au.id_auteur = e.id_auteur
ORDER BY o.titre, au.nom;

-- Q6
SELECT COUNT(*) AS nb_adherents_actifs
FROM adherent
WHERE statut_actif = TRUE;

-- Q7
SELECT a.id_adherent, a.nom, a.prenom, a.email
FROM adherent a
LEFT JOIN emprunt e ON e.id_adherent = a.id_adherent
WHERE e.id_emprunt IS NULL
ORDER BY a.nom, a.prenom;

-- Q8
SELECT ag.nom, COUNT(ex.id_exemplaire) AS nb_exemplaires
FROM agence ag
LEFT JOIN exemplaire ex ON ex.id_agence = ag.id_agence
GROUP BY ag.id_agence, ag.nom
ORDER BY nb_exemplaires DESC, ag.nom;

-- Q9
SELECT a.nom, a.prenom, o.titre, ex.code_barres, ag.nom AS agence, em.date_butoire AS echeance
FROM emprunt em
JOIN adherent a ON a.id_adherent = em.id_adherent
JOIN exemplaire ex ON ex.id_exemplaire = em.id_exemplaire
JOIN edition ed ON ed.id_edition = ex.id_edition
JOIN oeuvre o ON o.id_oeuvre = ed.id_oeuvre
JOIN agence ag ON ag.id_agence = ex.id_agence
WHERE em.date_retour IS NULL
ORDER BY em.date_butoire;

-- Q10
SELECT r.statut, r.id_reservation, r.date_reservation, a.nom, a.prenom, o.titre
FROM reservation r
JOIN adherent a ON a.id_adherent = r.id_adherent
JOIN oeuvre o ON o.id_oeuvre = r.id_oeuvre
WHERE r.statut = 'en_attente'
ORDER BY r.date_reservation, r.id_reservation;

-- Q11
SELECT o.titre, COUNT(em.id_emprunt) AS nb_emprunts
FROM oeuvre o
JOIN edition ed ON ed.id_oeuvre = o.id_oeuvre
JOIN exemplaire ex ON ex.id_edition = ed.id_edition
JOIN emprunt em ON em.id_exemplaire = ex.id_exemplaire
GROUP BY o.id_oeuvre 
ORDER BY nb_emprunts DESC, o.titre
LIMIT 5;

-- Q12
SELECT o.titre, c.nom AS categorie
FROM oeuvre o
JOIN classer cl ON cl.id_oeuvre = o.id_oeuvre
JOIN categorie_oeuvre c ON c.id_categorie = cl.id_categorie
ORDER BY c.nom, o.titre;

-- Q13
SELECT c.nom AS categorie, COUNT(em.id_emprunt) AS nb_emprunts
FROM categorie_oeuvre c
LEFT JOIN classer cl ON cl.id_categorie = c.id_categorie
LEFT JOIN edition ed ON ed.id_oeuvre = cl.id_oeuvre
LEFT JOIN exemplaire ex ON ex.id_edition = ed.id_edition
LEFT JOIN emprunt em ON em.id_exemplaire = ex.id_exemplaire
GROUP BY c.id_categorie, c.nom
ORDER BY nb_emprunts DESC, c.nom;

-- Q14
SELECT ex.code_barres, o.titre, src.nom  AS agence_source, dest.nom AS agence_destination,
    t.statut AS etat, t.date_depart, t.date_arrivee
FROM transfert t
JOIN exemplaire ex ON ex.id_exemplaire = t.id_exemplaire
JOIN edition ed ON ed.id_edition = ex.id_edition
JOIN oeuvre o ON o.id_oeuvre = ed.id_oeuvre
JOIN agence src ON src.id_agence = t.id_agence_source
JOIN agence dest ON dest.id_agence = t.id_agence_destination
ORDER BY t.date_depart;

-- Q15
SELECT o.id_oeuvre, o.titre
FROM oeuvre o
WHERE NOT EXISTS ( SELECT 1 FROM edition ed 
	JOIN exemplaire ex ON ex.id_edition = ed.id_edition 
    JOIN emprunt em ON em.id_exemplaire = ex.id_exemplaire
    WHERE ed.id_oeuvre = o.id_oeuvre
)
ORDER BY o.titre;


