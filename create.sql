-- create.sql
-- Δημιουργία της βάσης δεδομένων για τη Διαχείριση Ταινιών (Oracle SQL)

-- Πίνακας: Person
CREATE TABLE Person (
    person_id NUMBER CONSTRAINT person_pk PRIMARY KEY,
    birth_date DATE CONSTRAINT person_birth_date_nn NOT NULL,
    death_date DATE,
    CONSTRAINT person_death_date_chk CHECK (death_date IS NULL OR death_date > birth_date)
);

-- Πίνακας: Contributor
CREATE TABLE Contributor (
    person_id NUMBER CONSTRAINT contributor_pk PRIMARY KEY,
    CONSTRAINT contributor_person_fk FOREIGN KEY (person_id) REFERENCES Person(person_id) ON DELETE CASCADE
);

-- Πίνακας: Profession
CREATE TABLE Profession (
    profession_name VARCHAR2(100) CONSTRAINT profession_pk PRIMARY KEY
);

-- Πίνακας: Works_As
CREATE TABLE Works_As (
    person_id NUMBER CONSTRAINT works_as_person_nn NOT NULL,
    profession_name VARCHAR2(100) CONSTRAINT works_as_profession_nn NOT NULL,
    CONSTRAINT works_as_pk PRIMARY KEY (person_id, profession_name),
    CONSTRAINT works_as_person_fk FOREIGN KEY (person_id) REFERENCES Contributor(person_id) ON DELETE CASCADE,
    CONSTRAINT works_as_profession_fk FOREIGN KEY (profession_name) REFERENCES Profession(profession_name)
);

-- Πίνακας: Movie
CREATE TABLE Movie (
    movie_id NUMBER CONSTRAINT movie_pk PRIMARY KEY,
    title VARCHAR2(255) NOT NULL,
    release_year NUMBER(4) CONSTRAINT movie_release_year_nn NOT NULL ,
    duration NUMBER NOT NULL CHECK (duration > 0),
    budget NUMBER(15,2) CHECK (budget >= 0),
    revenue NUMBER(15,2) CHECK (revenue >= 0),
    votes NUMBER CHECK (votes >= 0),
    vote_avg NUMBER(4,2) CHECK (vote_avg BETWEEN 0 AND 10),
    sequel NUMBER UNIQUE,
    CONSTRAINT movie_sequel_fk FOREIGN KEY (sequel) REFERENCES Movie(movie_id)
);

-- Πίνακας: Genre
CREATE TABLE Genre (
    genre_name VARCHAR2(100) CONSTRAINT genre_pk PRIMARY KEY
);

-- Πίνακας: Movie_Genre
CREATE TABLE Movie_Genre (
    movie_id NUMBER CONSTRAINT movie_genre_movie_nn NOT NULL,
    genre_name VARCHAR2(100) CONSTRAINT movie_genre_genre_nn NOT NULL,
    CONSTRAINT movie_genre_pk PRIMARY KEY (movie_id, genre_name),
    CONSTRAINT movie_genre_movie_fk FOREIGN KEY (movie_id) REFERENCES Movie(movie_id) ON DELETE CASCADE,
    CONSTRAINT movie_genre_genre_fk FOREIGN KEY (genre_name) REFERENCES Genre(genre_name)
);

-- Πίνακας: Keyword
CREATE TABLE Keyword (
    keyword_name VARCHAR2(100) CONSTRAINT keyword_pk PRIMARY KEY
);

-- Πίνακας: Movie_Keyword
CREATE TABLE Movie_Keyword (
    movie_id NUMBER CONSTRAINT movie_keyword_movie_nn NOT NULL,
    keyword_name VARCHAR2(100) CONSTRAINT movie_keyword_keyword_nn NOT NULL,
    CONSTRAINT movie_keyword_pk PRIMARY KEY (movie_id, keyword_name),
    CONSTRAINT movie_keyword_movie_fk FOREIGN KEY (movie_id) REFERENCES Movie(movie_id) ON DELETE CASCADE,
    CONSTRAINT movie_keyword_keyword_fk FOREIGN KEY (keyword_name) REFERENCES Keyword(keyword_name)
);

-- Πίνακας: ProductionCompany
CREATE TABLE ProductionCompany (
    name VARCHAR2(255) NOT NULL,
    country VARCHAR2(100) NOT NULL,
    founded_year NUMBER(4) CONSTRAINT pcompany_founded_year_nn NOT NULL,
    founder_id NUMBER NOT NULL,
    CONSTRAINT production_company_pk PRIMARY KEY (name, country),
    CONSTRAINT production_company_founder_fk FOREIGN KEY (founder_id) REFERENCES Person(person_id)
);

-- Πίνακας: Produced_By
CREATE TABLE Produced_By (
    movie_id NUMBER CONSTRAINT produced_by_movie_nn NOT NULL,
    company_name VARCHAR2(255) CONSTRAINT produced_by_company_name_nn NOT NULL,
    company_country VARCHAR2(100) CONSTRAINT produced_by_company_country_nn NOT NULL,
    CONSTRAINT produced_by_pk PRIMARY KEY (movie_id, company_name, company_country),
    CONSTRAINT produced_by_movie_fk FOREIGN KEY (movie_id) REFERENCES Movie(movie_id) ON DELETE CASCADE,
    CONSTRAINT produced_by_company_fk FOREIGN KEY (company_name, company_country) REFERENCES ProductionCompany(name, country)
);

-- Πίνακας: Directed_By
CREATE TABLE Directed_By (
    person_id NUMBER CONSTRAINT directed_by_person_nn NOT NULL,
    movie_id NUMBER CONSTRAINT directed_by_movie_nn NOT NULL,
    CONSTRAINT directed_by_pk PRIMARY KEY (person_id, movie_id),
    CONSTRAINT directed_by_person_fk FOREIGN KEY (person_id) REFERENCES Contributor(person_id) ON DELETE CASCADE,
    CONSTRAINT directed_by_movie_fk FOREIGN KEY (movie_id) REFERENCES Movie(movie_id) ON DELETE CASCADE
);

-- Πίνακας: Role (με αντικατάσταση ENUM με CHECK constraint)
CREATE TABLE Role (
    role_title VARCHAR2(100) NOT NULL,
    role_type VARCHAR2(20) CONSTRAINT role_type_nn NOT NULL CHECK (role_type IN ('καλός', 'κακός', 'ουδέτερος')),
    role_description VARCHAR2(255) NOT NULL,
    CONSTRAINT role_pk PRIMARY KEY (role_title, role_type, role_description)
);

-- Πίνακας: Acts_in
CREATE TABLE Acts_in (
    person_id NUMBER NOT NULL,
    movie_id NUMBER NOT NULL,
    role_title VARCHAR2(100) NOT NULL,
     role_type VARCHAR2(20) CONSTRAINT acts_in_role_type_nn NOT NULL CHECK (role_type IN ('καλός', 'κακός', 'ουδέτερος')),
    role_description VARCHAR2(255) NOT NULL,
    CONSTRAINT acts_in_pk PRIMARY KEY (person_id, movie_id, role_title, role_type, role_description),
    CONSTRAINT acts_in_person_fk FOREIGN KEY (person_id) REFERENCES Contributor(person_id) ON DELETE CASCADE,
    CONSTRAINT acts_in_movie_fk FOREIGN KEY (movie_id) REFERENCES Movie(movie_id) ON DELETE CASCADE,
    CONSTRAINT acts_in_role_fk FOREIGN KEY (role_title, role_type, role_description) REFERENCES Role(role_title, role_type, role_description)
);


