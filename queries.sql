-- 1 Véhicules disponibles aujourd'hui

SELECT
    vehicules.matricule,
    vehicules.marque,
    vehicules.modele
FROM vehicules
LEFT JOIN reservation
    ON vehicules.matricule = reservation.matricule
    AND CURDATE() BETWEEN reservation.date_debut AND reservation.date_fin
    AND reservation.statut <> 'annulee'
WHERE reservation.ref_reservation IS NULL;


-- Requête 2 : Réservations d'un client

SELECT
    reservation.ref_reservation,
    client.nom,
    vehicules.modele,
    vehicules.matricule
FROM client
INNER JOIN reservation
    ON client.tele = reservation.tele
INNER JOIN vehicules
    ON vehicules.matricule = reservation.matricule
WHERE client.tele = '0612345601';




-- Q3 : Chiffre d'affaires par mois

SELECT
    YEAR(date_paiment) AS annee,
    MONTH(date_paiment) AS mois,
    SUM(montant) / 100 AS chiffre_affaire
FROM paiment
GROUP BY
    YEAR(date_paiment),
    MONTH(date_paiment)
ORDER BY
    annee,
    mois;





-- Q4 : Clients qui n'ont jamais reserve

SELECT
    client.nom,
    client.tele
FROM client
LEFT JOIN reservation
    ON client.tele = reservation.tele
WHERE reservation.ref_reservation IS NULL;




-- Q5 : Vehicules dont le prix par jour depasse la moyenne

SELECT
    v.matricule,
    v.marque,
    v.prix_jour_centimes
FROM vehicules v
WHERE v.prix_jour_centimes > (
    SELECT AVG(prix_jour_centimes)
    FROM vehicules
);




-- Q6 : Afficher le nombre de réservations pour chaque statut


SELECT
    COUNT(*) AS nombre_reservations,
    r.statut
FROM reservation r
GROUP BY r.statut;



-- Q7 : Afficher les clients ayant effectué plus de 2 réservations

SELECT
    COUNT(*) AS nombre_reservations,
    c.nom,
    c.tele
FROM client c
INNER JOIN reservation
    ON c.tele = reservation.tele
GROUP BY reservation.tele
HAVING nombre_reservations > 2;



-- Q8 : Afficher le total des paiements encaissés pour chaque véhicule.
SELECT
    SUM(montant) AS total_encaissé,
    v.matricule,
    v.marque,
    v.modele
FROM vehicules v
INNER JOIN reservation
    ON v.matricule = reservation.matricule
INNER JOIN paiment
    ON reservation.ref_reservation = paiment.ref_reservation
GROUP BY v.matricule;




-- Q9 : Afficher les entretiens prévus dans les 30 prochains jours.
SELECT
    e.ref_entretien,
    e.matricule,
    e.type,
    e.date_prevue
FROM entretien e
WHERE e.date_prevue >= CURDATE()
AND e.date_prevue <= DATE_ADD(CURDATE(), INTERVAL 30 DAY);





-- Q10 : Afficher les 3 véhicules les plus loués avec leur nombre de réservations.

SELECT
    COUNT(*) AS nb_reservation,
    v.matricule,
    v.marque,
    v.modele
FROM vehicules v
INNER JOIN reservation
    ON v.matricule = reservation.matricule
GROUP BY v.matricule
ORDER BY nb_reservation DESC
LIMIT 3;
