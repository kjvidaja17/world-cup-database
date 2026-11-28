# World Cup Database

A PostgreSQL database project developed as part of the freeCodeCamp Relational Database Certification. This project uses SQL and Bash scripting to import, organize, and analyze FIFA World Cup match data.

## Project Overview

The project builds a relational database containing World Cup match results from the supplied `games.csv` dataset.

It includes:
- A relational database with teams and games tables.
- A Bash script that imports CSV data into PostgreSQL.
- SQL queries that retrieve and analyze match statistics.
- A PostgreSQL database backup for restoration and reuse.

## Database Structure

The database contains two tables:

### 1. teams

| Column | Data Type | Constraints |
|---|---|---|
| team_id | SERIAL | Primary Key, NOT NULL |
| name | VARCHAR | UNIQUE, NOT NULL |

Stores each unique participating team.

### 2. games

| Column | Data Type | Constraints |
|---|---|---|
| game_id | SERIAL | Primary Key, NOT NULL |
| year | INT | NOT NULL |
| round | VARCHAR | NOT NULL |
| winner_id | INT | Foreign Key, NOT NULL |
| opponent_id | INT | Foreign Key, NOT NULL |
| winner_goals | INT | NOT NULL |
| opponent_goals | INT | NOT NULL |

The `winner_id` and `opponent_id` columns reference `teams.team_id`, establishing relationships between match records and participating teams.

## Database Results

| Metric | Result |
|---|---:|
| Unique teams | 24 |
| Game records | 32 |
| Invalid foreign key references | 0 |
| Missing required game values | 0 |
| Official freeCodeCamp tests passed | 11/11 |

## Project Files

| File | Description |
|---|---|
| `worldcup.sql` | PostgreSQL database dump containing the database structure and data |
| `insert_data.sh` | Bash script that imports CSV data and populates the database |
| `queries.sh` | Bash script containing SQL queries for match data analysis |
| `games.csv` | Original dataset supplied by freeCodeCamp |
| `expected_output.txt` | Reference output supplied by freeCodeCamp |

## SQL Concepts Demonstrated

- Relational database design
- Primary keys and foreign keys
- SERIAL and auto-incrementing identifiers
- UNIQUE and NOT NULL constraints
- INNER JOIN and table relationships
- Aggregate functions
- GROUP BY and ORDER BY
- Filtering and conditional queries
- Database import and export

## Bash Scripting Concepts Demonstrated

- Reading CSV files
- Processing input data using loops
- Command substitution
- Executing PostgreSQL commands from Bash
- Using variables to capture query results
- Automating database population
- File permissions and executable scripts

## Technologies Used

- PostgreSQL
- SQL
- Bash
- Linux command-line environment
- freeCodeCamp CodeRoad

## Running the Project

### Prerequisites

- PostgreSQL
- Bash shell
- Access to a PostgreSQL user with the required database permissions

### Restore the Database

The database can be restored from the included SQL dump:

```bash
psql -U postgres < worldcup.sql
```

### Run the Scripts

Navigate to the project directory and grant execution permissions:

```bash
chmod +x insert_data.sh queries.sh
```

Run the data import script:

```bash
./insert_data.sh
```

Run the analytical queries:

```bash
./queries.sh
```

The scripts use the PostgreSQL `freecodecamp` user and the `worldcup` database.

## Verification

The project was validated using the freeCodeCamp automated test suite.

**Result: 11 tests passed, 0 failed, 0 skipped.**

Additional checks confirmed the expected team and game counts, valid foreign key relationships, required NOT NULL constraints, executable script permissions, and exact query output matching the supplied reference file.

## Learning Outcomes

This project provided practical experience in designing relational databases, managing primary and foreign key relationships, importing structured CSV data, automating database operations using Bash, and writing SQL queries to analyze relational data.

Completed as part of the freeCodeCamp Relational Database Certification curriculum.

[freeCodeCamp](https://www.freecodecamp.org/)
