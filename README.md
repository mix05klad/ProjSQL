# Movie Database (Oracle SQL)

This project is a **relational database system** developed in **Oracle SQL** as part of the **Databases (SQL Coding and Theory)** course.  
It was created collaboratively as a team project, focusing on designing a complete database schema, implementing integrity constraints, and writing advanced SQL queries for data analysis.

The goal of the project was to model and manage data related to movies, contributors, companies, and genres, while demonstrating strong database design principles, normalization, and complex query logic.

---

## Project Overview

The **Movie Database** manages information about:
- People involved in film production (actors, directors, founders)
- Movies and their attributes (title, release year, duration, budget, revenue, etc.)
- Production companies
- Genres and keywords
- Relationships between contributors, roles, and movies

The database schema was implemented using **Oracle SQL**, including all tables, relationships, and constraints.  
A companion `insert.sql` file contains sample data for testing, and the included queries demonstrate the database’s analytical capabilities.

> **Note:** Some table names, comments, or constraint labels are written in **Greek**, since the project was developed for a Greek academic environment.

---

## Features and Design Highlights

- **Normalized relational schema** ensuring data consistency and integrity  
- **Primary, foreign, and composite keys** enforcing relationships between entities  
- **Check constraints** for data validation (e.g., positive values, date logic, allowed role types)  
- **Cascading deletions** for dependent entities  
- **Queries with joins, grouping, aggregation, and filtering**  
- **Subqueries and set operations** for more complex analytical tasks  

---

## Database Structure

The project includes the following main tables:

| Table | Description |
|-------|--------------|
| **Person** | Basic personal information (ID, birth/death dates) |
| **Contributor** | People who contribute to films (actors, directors, etc.) |
| **Profession** | List of possible professions in the film industry |
| **Works_As** | Links contributors with their professions |
| **Movie** | Contains all details about movies (title, release year, duration, ratings, etc.) |
| **Genre** | Defines film genres (Action, Comedy, Drama, etc.) |
| **Movie_Genre** | Many-to-many relationship between movies and genres |
| **Keyword** | Keywords describing movies |
| **Movie_Keyword** | Associates keywords with movies |
| **ProductionCompany** | Information about production companies (name, country, founder) |
| **Produced_By** | Links movies with production companies |
| **Directed_By** | Connects directors with their movies |
| **Role** | Defines acting roles with type (good, evil, neutral) |
| **Acts_in** | Relationship between actors, movies, and their roles |

---

## Example SQL Queries

Below are examples of the types of analytical queries implemented in this project:

1. **Find all action movies longer than 120 minutes**
   ```sql
   SELECT M.title, M.duration
   FROM Movie M
   JOIN Movie_Genre MG ON M.movie_id = MG.movie_id
   WHERE MG.genre_name = 'Action'
     AND M.duration > 120;
2. **Top 3 movies with the largest number of contributors (actors and directors)**
    ```sql
    SELECT M.title, COUNT(DISTINCT A.person_id) + COUNT(DISTINCT D.person_id) AS total_contributors
    FROM Movie M
    LEFT JOIN Acts_in A ON M.movie_id = A.movie_id
    LEFT JOIN Directed_By D ON M.movie_id = D.movie_id
    GROUP BY M.movie_id, M.title
    ORDER BY total_contributors DESC
    FETCH FIRST 3 ROWS ONLY;
3. **Production companies with total revenue over 500 million dollars**
    ```sql
    SELECT PC.name, SUM(M.revenue) AS total_revenue
    FROM ProductionCompany PC
    JOIN Produced_By PB ON PC.name = PB.company_name AND PC.country = PB.company_country
    JOIN Movie M ON PB.movie_id = M.movie_id
    GROUP BY PC.name, PC.country
    HAVING SUM(M.revenue) > 500000000;
## How to Use

1. Open the SQL script [`create.sql`](create.sql) in **Oracle SQL Developer** or any compatible environment.  
2. Run the script to create the database schema.  
3. Optionally, execute the [`insert.sql`](insert.sql) script to populate the tables with sample data.  
4. Test or modify the example queries to explore the data.

## What I Learned
This project helped me gain practical experience in:

- Designing and normalizing relational databases

- Implementing integrity constraints and relationships

- Writing advanced SQL queries using joins, subqueries, and aggregation

- Understanding cascading dependencies and referential integrity

- Collaborating in a team environment using shared SQL development tools

It was my first large-scale experience designing a complete schema from scratch, and it gave me a strong understanding of how structured data models support real-world systems.