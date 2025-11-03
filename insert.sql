-- ===================================
-- Inserts for Movie Management Schema
-- ===================================

-- ======== Person ========
-- Directors
INSERT INTO Person (person_id, birth_date, death_date) VALUES (1, DATE '1960-01-01', NULL);
INSERT INTO Person (person_id, birth_date, death_date) VALUES (2, DATE '1970-02-02', NULL);
INSERT INTO Person (person_id, birth_date, death_date) VALUES (3, DATE '1980-03-03', NULL);
INSERT INTO Person (person_id, birth_date, death_date) VALUES (4, DATE '1965-04-04', NULL);
INSERT INTO Person (person_id, birth_date, death_date) VALUES (5, DATE '1975-05-05', NULL);
INSERT INTO Person (person_id, birth_date, death_date) VALUES (6, DATE '1985-06-06', NULL);
INSERT INTO Person (person_id, birth_date, death_date) VALUES (7, DATE '1968-07-07', NULL);
INSERT INTO Person (person_id, birth_date, death_date) VALUES (8, DATE '1978-08-08', NULL);

-- Actors
INSERT INTO Person (person_id, birth_date, death_date) VALUES (9, DATE '1970-01-16', NULL);
INSERT INTO Person (person_id, birth_date, death_date) VALUES (10, DATE '1965-02-21', NULL);
INSERT INTO Person (person_id, birth_date, death_date) VALUES (11, DATE '1990-04-30', NULL);
INSERT INTO Person (person_id, birth_date, death_date) VALUES (12, DATE '1970-06-26', NULL);
INSERT INTO Person (person_id, birth_date, death_date) VALUES (13, DATE '1965-01-29', NULL);
INSERT INTO Person (person_id, birth_date, death_date) VALUES (14, DATE '1990-07-11', NULL);
INSERT INTO Person (person_id, birth_date, death_date) VALUES (15, DATE '1990-02-04', NULL);
INSERT INTO Person (person_id, birth_date, death_date) VALUES (16, DATE '1965-11-06', NULL);
INSERT INTO Person (person_id, birth_date, death_date) VALUES (17, DATE '1970-12-07', NULL);
INSERT INTO Person (person_id, birth_date, death_date) VALUES (18, DATE '1965-08-12', NULL);
INSERT INTO Person (person_id, birth_date, death_date) VALUES (19, DATE '1965-03-21', NULL);
INSERT INTO Person (person_id, birth_date, death_date) VALUES (20, DATE '1990-04-11', NULL);
INSERT INTO Person (person_id, birth_date, death_date) VALUES (21, DATE '1970-08-01', NULL);
INSERT INTO Person (person_id, birth_date, death_date) VALUES (22, DATE '1965-04-01', NULL);
INSERT INTO Person (person_id, birth_date, death_date) VALUES (23, DATE '1970-05-12', NULL);
INSERT INTO Person (person_id, birth_date, death_date) VALUES (24, DATE '1970-06-15', NULL);
INSERT INTO Person (person_id, birth_date, death_date) VALUES (25, DATE '1990-01-25', NULL);
INSERT INTO Person (person_id, birth_date, death_date) VALUES (26, DATE '1965-10-17', NULL);
INSERT INTO Person (person_id, birth_date, death_date) VALUES (27, DATE '1990-01-01', NULL);
INSERT INTO Person (person_id, birth_date, death_date) VALUES (28, DATE '1970-12-04', NULL);

-- Founders
INSERT INTO Person (person_id, birth_date, death_date) VALUES (29, DATE '1950-01-01', NULL);
INSERT INTO Person (person_id, birth_date, death_date) VALUES (30, DATE '1955-01-01', NULL);
INSERT INTO Person (person_id, birth_date, death_date) VALUES (31, DATE '1960-01-01', NULL);
INSERT INTO Person (person_id, birth_date, death_date) VALUES (32, DATE '1965-01-01', NULL);

-- ======== Contributor ========
INSERT INTO Contributor (person_id) SELECT person_id FROM Person WHERE person_id BETWEEN 1 AND 28;

-- ======== Profession ========
INSERT INTO Profession (profession_name) VALUES ('Actor');
INSERT INTO Profession (profession_name) VALUES ('Director');

-- ======== Works_As ========
-- Directors
INSERT INTO Works_As (person_id, profession_name) SELECT person_id, 'Director' FROM Contributor WHERE person_id BETWEEN 1 AND 8;
-- Actors
INSERT INTO Works_As (person_id, profession_name) SELECT person_id, 'Actor' FROM Contributor WHERE person_id BETWEEN 9 AND 28;

-- ======== Movie ========
INSERT INTO Movie (movie_id, title, release_year, duration, budget, revenue, votes, vote_avg, sequel) VALUES (1001, 'Echoes of Time', 2010, 110, 4000000, 15000000, 12000, 7.2, NULL);
INSERT INTO Movie (movie_id, title, release_year, duration, budget, revenue, votes, vote_avg, sequel) VALUES (1002, 'The Final Hour', 2012, 125, 8000000, 20000000, 18000, 7.9, 1001);
INSERT INTO Movie (movie_id, title, release_year, duration, budget, revenue, votes, vote_avg, sequel) VALUES (1003, 'Starlight', 2015, 95, 2000000, 5000000, 5000, 6.8, NULL);
INSERT INTO Movie (movie_id, title, release_year, duration, budget, revenue, votes, vote_avg, sequel) VALUES (1004, 'Lost Horizon', 2011, 130, 6000000, 22000000, 22000, 8.3, NULL);
INSERT INTO Movie (movie_id, title, release_year, duration, budget, revenue, votes, vote_avg, sequel) VALUES (1005, 'The Reckoning', 2013, 105, 7000000, 17000000, 14000, 7.1, 1004);
INSERT INTO Movie (movie_id, title, release_year, duration, budget, revenue, votes, vote_avg, sequel) VALUES (1006, 'Into the Shadows', 2018, 102, 3500000, 13000000, 10000, 6.9, NULL);
INSERT INTO Movie (movie_id, title, release_year, duration, budget, revenue, votes, vote_avg, sequel) VALUES (1007, 'Rise of Legends', 2020, 140, 9000000, 30000000, 25000, 8.5, NULL);
INSERT INTO Movie (movie_id, title, release_year, duration, budget, revenue, votes, vote_avg, sequel) VALUES (1008, 'Frozen Empire', 2022, 118, 10000000, 33000000, 27000, 8.1, NULL);
INSERT INTO Movie (movie_id, title, release_year, duration, budget, revenue, votes, vote_avg, sequel) VALUES (1009, 'Digital Dreams', 2021, 108, 4200000, 12500000, 9000, 7.0, NULL);
INSERT INTO Movie (movie_id, title, release_year, duration, budget, revenue, votes, vote_avg, sequel) VALUES (1010, 'Crimson Sky', 2023, 122, 7500000, 21000000, 15000, 7.4, NULL);
INSERT INTO Movie (movie_id, title, release_year, duration, budget, revenue, votes, vote_avg, sequel) VALUES (100, 'The Great Escape', 1963, 172, 3000000, 12000000, 200000, 8.5, NULL);

INSERT INTO Movie (movie_id, title, release_year, duration, budget, revenue, votes, vote_avg, sequel) VALUES (101, 'The Great Escape II', 1966, 130, 5000000, 15000000, 100000, 7.9, 100);


-- ======== ProductionCompany ========
INSERT INTO ProductionCompany (name, country, founded_year, founder_id) VALUES ('Nova Studios', 'USA', 1990, 29);
INSERT INTO ProductionCompany (name, country, founded_year, founder_id) VALUES ('BlueLight Pictures', 'UK', 1985, 30);
INSERT INTO ProductionCompany (name, country, founded_year, founder_id) VALUES ('Sunset Productions', 'Canada', 2000, 31);
INSERT INTO ProductionCompany (name, country, founded_year, founder_id) VALUES ('Omega Films', 'Australia', 1998, 32);

-- ======== Produced_By ========
INSERT INTO Produced_By VALUES (1001, 'Nova Studios', 'USA');
INSERT INTO Produced_By VALUES (1002, 'Nova Studios', 'USA');
INSERT INTO Produced_By VALUES (1003, 'BlueLight Pictures', 'UK');
INSERT INTO Produced_By VALUES (1004, 'Sunset Productions', 'Canada');
INSERT INTO Produced_By VALUES (1005, 'Sunset Productions', 'Canada');
INSERT INTO Produced_By VALUES (1006, 'Omega Films', 'Australia');
INSERT INTO Produced_By VALUES (1007, 'Omega Films', 'Australia');
INSERT INTO Produced_By VALUES (1008, 'Nova Studios', 'USA');
INSERT INTO Produced_By VALUES (1009, 'BlueLight Pictures', 'UK');
INSERT INTO Produced_By VALUES (1010, 'Sunset Productions', 'Canada');

-- ======== Directed_By ========
INSERT INTO Directed_By VALUES (1, 1001);
INSERT INTO Directed_By VALUES (1, 1002);
INSERT INTO Directed_By VALUES (2, 1003);
INSERT INTO Directed_By VALUES (3, 1004);
INSERT INTO Directed_By VALUES (4, 1005);
INSERT INTO Directed_By VALUES (5, 1006);
INSERT INTO Directed_By VALUES (6, 1007);
INSERT INTO Directed_By VALUES (7, 1008);
INSERT INTO Directed_By VALUES (8, 1009);
INSERT INTO Directed_By VALUES (2, 1010);

-- ======== Role ========
INSERT INTO Role VALUES ('Hero', 'καλός', 'Brave protagonist');
INSERT INTO Role VALUES ('Villain', 'κακός', 'Main antagonist');
INSERT INTO Role VALUES ('Sidekick', 'ουδέτερος', 'Loyal companion');

-- ======== Acts_in ========
INSERT INTO Acts_in VALUES (9, 1001, 'Hero', 'καλός', 'Brave protagonist');
INSERT INTO Acts_in VALUES (10, 1001, 'Sidekick', 'ουδέτερος', 'Loyal companion');

INSERT INTO Acts_in VALUES (11, 1002, 'Hero', 'καλός', 'Brave protagonist');
INSERT INTO Acts_in VALUES (12, 1002, 'Villain', 'κακός', 'Main antagonist');

INSERT INTO Acts_in VALUES (13, 1003, 'Hero', 'καλός', 'Brave protagonist');
INSERT INTO Acts_in VALUES (14, 1003, 'Sidekick', 'ουδέτερος', 'Loyal companion');

INSERT INTO Acts_in VALUES (15, 1004, 'Hero', 'καλός', 'Brave protagonist');
INSERT INTO Acts_in VALUES (16, 1004, 'Villain', 'κακός', 'Main antagonist');

INSERT INTO Acts_in VALUES (17, 1005, 'Hero', 'καλός', 'Brave protagonist');
INSERT INTO Acts_in VALUES (18, 1005, 'Sidekick', 'ουδέτερος', 'Loyal companion');

INSERT INTO Acts_in VALUES (19, 1006, 'Hero', 'καλός', 'Brave protagonist');
INSERT INTO Acts_in VALUES (20, 1006, 'Villain', 'κακός', 'Main antagonist');

INSERT INTO Acts_in VALUES (21, 1007, 'Hero', 'καλός', 'Brave protagonist');
INSERT INTO Acts_in VALUES (22, 1007, 'Sidekick', 'ουδέτερος', 'Loyal companion');

INSERT INTO Acts_in VALUES (23, 1008, 'Hero', 'καλός', 'Brave protagonist');
INSERT INTO Acts_in VALUES (24, 1008, 'Villain', 'κακός', 'Main antagonist');

INSERT INTO Acts_in VALUES (25, 1009, 'Hero', 'καλός', 'Brave protagonist');
INSERT INTO Acts_in VALUES (26, 1009, 'Sidekick', 'ουδέτερος', 'Loyal companion');

INSERT INTO Acts_in VALUES (27, 1010, 'Hero', 'καλός', 'Brave protagonist');
INSERT INTO Acts_in VALUES (28, 1010, 'Villain', 'κακός', 'Main antagonist');

-- ======== Genre ========
INSERT INTO Genre (genre_name) VALUES ('Action');
INSERT INTO Genre (genre_name) VALUES ('Drama');

-- ======== Movie_Genre ========
INSERT INTO Movie_Genre (movie_id, genre_name) VALUES (100, 'Action');
INSERT INTO Movie_Genre (movie_id, genre_name) VALUES (100, 'Drama');
INSERT INTO Movie_Genre (movie_id, genre_name) VALUES (101, 'Action');

-- ======== Keyword ========Keyword
INSERT INTO Keyword (keyword_name) VALUES ('prisoner of war');
INSERT INTO Keyword (keyword_name) VALUES ('escape');

-- ======== Movie_Keyword ========
INSERT INTO Movie_Keyword (movie_id, keyword_name) VALUES (100, 'prisoner of war');
INSERT INTO Movie_Keyword (movie_id, keyword_name) VALUES (100, 'escape');

-- Extended Inserts for Movie Management Schema

-- ======== Movie_Genre ========
-- Για να καλυφθεί το ερώτημα 1
INSERT INTO Movie_Genre (movie_id, genre_name) VALUES (1002, 'Action');
INSERT INTO Movie_Genre (movie_id, genre_name) VALUES (1004, 'Action');
INSERT INTO Movie_Genre (movie_id, genre_name) VALUES (1007, 'Action');
INSERT INTO Movie_Genre (movie_id, genre_name) VALUES (1008, 'Action');
INSERT INTO Movie_Genre (movie_id, genre_name) VALUES (1010, 'Action');



-- Ερώτημα 3: Εισάγουμε επιπλέον ηθοποιούς στην ταινία Echoes of Time (1001)
INSERT INTO Acts_in VALUES (13, 1001, 'Villain', 'κακός', 'Main antagonist');
INSERT INTO Acts_in VALUES (14, 1001, 'Sidekick', 'ουδέτερος', 'Loyal companion');


INSERT INTO Directed_By VALUES (5, 1007);
INSERT INTO Directed_By VALUES (5, 1008);

-- Ερώτημα 5: Εισάγουμε ταινίες για την Warner Bros (για να έχουν αρκετά έσοδα)
INSERT INTO ProductionCompany (name, country, founded_year, founder_id) VALUES ('Warner Bros', 'USA', 1923, 30);
INSERT INTO Produced_By VALUES (1007, 'Warner Bros', 'USA');
INSERT INTO Produced_By VALUES (1008, 'Warner Bros', 'USA');

-- Ερώτημα 6: Εισάγουμε ηθοποιό με περισσότερες από 5 ταινίες
INSERT INTO Acts_in VALUES (25, 1002, 'Hero', 'καλός', 'Brave protagonist');
INSERT INTO Acts_in VALUES (25, 1003, 'Villain', 'κακός', 'Main antagonist');
INSERT INTO Acts_in VALUES (25, 1004, 'Sidekick', 'ουδέτερος', 'Loyal companion');
INSERT INTO Acts_in VALUES (25, 1005, 'Hero', 'καλός', 'Brave protagonist');
INSERT INTO Acts_in VALUES (25, 1006, 'Villain', 'κακός', 'Main antagonist');

-- Ερώτημα 7: Εισάγουμε μια εταιρεία παραγωγής με συνολικά έσοδα πάνω από 500 εκατομμύρια
INSERT INTO ProductionCompany (name, country, founded_year, founder_id) VALUES ('Titan Pictures', 'USA', 1980, 31);
INSERT INTO Produced_By VALUES (1001, 'Titan Pictures', 'USA');
INSERT INTO Produced_By VALUES (1002, 'Titan Pictures', 'USA');
INSERT INTO Produced_By VALUES (1003, 'Titan Pictures', 'USA');
INSERT INTO Produced_By VALUES (1004, 'Titan Pictures', 'USA');
INSERT INTO Produced_By VALUES (1005, 'Titan Pictures', 'USA');
-- Ερώτημα 7: αυξάνουμε τα έσοδα για Titan Pictures
UPDATE Movie SET revenue = 120000000 WHERE movie_id = 1001;
UPDATE Movie SET revenue = 130000000 WHERE movie_id = 1002;
UPDATE Movie SET revenue = 90000000 WHERE movie_id = 1003;
UPDATE Movie SET revenue = 95000000 WHERE movie_id = 1004;
UPDATE Movie SET revenue = 85000000 WHERE movie_id = 1005;

-- Ερώτημα 8: Εισάγουμε σκηνοθέτη με τουλάχιστον 2 sequels με βαθμολογία πάνω από 7
INSERT INTO Directed_By VALUES (6, 1002);
INSERT INTO Directed_By VALUES (6, 1005);

-- Ερώτημα 9: Σκηνοθέτης που έχει παίξει σε όλες τις ταινίες του
INSERT INTO Acts_in VALUES (7, 1008, 'Hero', 'καλός', 'Brave protagonist');



