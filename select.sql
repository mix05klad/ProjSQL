-- Select Queries

-- 1. Ποιοι είναι οι τίτλοι και οι διάρκειες όλων των ταινιών δράσης που έχουν διάρκεια
-- μεγαλύτερη από 120 λεπτά;
SELECT M.title, M.duration
FROM Movie M
JOIN Movie_Genre MG ON M.movie_id = MG.movie_id
WHERE MG.genre_name = 'Action'
  AND M.duration > 120;

-- 2. Ποιες είναι οι 3 ταινίες με τον μεγαλύτερο αριθμό συντελεστών (ηθοποιούς και
-- σκηνοθέτες);
SELECT M.title, COUNT(DISTINCT A.person_id) + COUNT(DISTINCT D.person_id) AS total_contributors
FROM Movie M
LEFT JOIN Acts_in A ON M.movie_id = A.movie_id
LEFT JOIN Directed_By D ON M.movie_id = D.movie_id
GROUP BY M.movie_id, M.title
ORDER BY total_contributors DESC
FETCH FIRST 3 ROWS ONLY;

--Β Τρόπος--
SELECT title, COUNT(DISTINCT person_id) AS total_contributors
FROM (
    SELECT M.movie_id, M.title, A.person_id
    FROM Movie M
    JOIN Acts_in A ON M.movie_id = A.movie_id
    UNION
    SELECT M.movie_id, M.title, D.person_id
    FROM Movie M
    JOIN Directed_By D ON M.movie_id = D.movie_id
)
GROUP BY title
ORDER BY total_contributors DESC
FETCH FIRST 3 ROWS ONLY;


-- 3. Ποιοι ηθοποιοί έχουν συμμετάσχει στην ταινία με τίτλο της επιλογής σας; 
SELECT P.person_id, P.birth_date
FROM Person P
JOIN Acts_in A ON P.person_id = A.person_id
JOIN Movie M ON A.movie_id = M.movie_id
WHERE M.title = 'Echoes of Time';

-- 4. Ποιες ταινίες σκηνοθέτησε ο σκηνοθέτης που θα επιλέξετε και ποια ήταν η μέση
-- βαθμολογία τους;
SELECT M.title, M.vote_avg
FROM Movie M
JOIN Directed_By D ON M.movie_id = D.movie_id
WHERE D.person_id = 2;

-- 5. Ποιες είναι οι 2 ταινίες (τίτλοι) με τα περισσότερα έσοδα που έχει παράγει η εταιρεία
-- παραγωγής "Warner Bros"; 
SELECT M.title
FROM Movie M
JOIN Produced_By PB ON M.movie_id = PB.movie_id
WHERE PB.company_name = 'Warner Bros'
ORDER BY M.revenue DESC
FETCH FIRST 2 ROWS ONLY;

-- 6. Ποιοι ηθοποιοί έχουν παίξει σε περισσότερες από 5 διαφορετικές ταινίες;
SELECT P.person_id, COUNT(DISTINCT A.movie_id) AS movie_count
FROM Acts_in A
JOIN Person P ON P.person_id = A.person_id
GROUP BY P.person_id
HAVING COUNT(DISTINCT A.movie_id) > 5;



-- 7. Ποιες εταιρείες παραγωγής έχουν συνολικά έσοδα άνω των 500 εκατομμυρίων δολαρίων
-- από τις ταινίες που έχουν παράγει;
SELECT 
    PC.name,
    SUM(M.revenue) AS total_revenue
FROM ProductionCompany PC
JOIN Produced_By PB ON PC.name = PB.company_name AND PC.country = PB.company_country
JOIN Movie M ON PB.movie_id = M.movie_id
GROUP BY PC.name, PC.country
HAVING SUM(M.revenue) > 500000000;

-- 8. Ποιοι είναι οι σκηνοθέτες που έχουν σκηνοθετήσει τουλάχιστον 2 ταινίες που είναι sequels
-- και έχουν βαθμολογία πάνω από 7; 
SELECT 
    d.person_id,
    COUNT(DISTINCT m.movie_id) AS sequel_count
FROM Directed_By d
JOIN Movie m ON d.movie_id = m.movie_id
WHERE m.sequel IS NOT NULL
  AND m.vote_avg > 7
GROUP BY d.person_id
HAVING COUNT(DISTINCT m.movie_id) >= 2;

-- 9. Ποιος σκηνοθέτης έχει παίξει σε όλες τις ταινίες που έχει σκηνοθετήσει; 
SELECT d.person_id
FROM Directed_By d
GROUP BY d.person_id
HAVING COUNT(DISTINCT d.movie_id) = (
    SELECT COUNT(DISTINCT m.movie_id)
    FROM Movie m
    JOIN Directed_By d2 ON m.movie_id = d2.movie_id
    JOIN Acts_in a ON m.movie_id = a.movie_id
    WHERE d2.person_id = d.person_id
    AND a.person_id = d.person_id
);

