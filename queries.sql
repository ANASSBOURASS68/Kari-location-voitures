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
