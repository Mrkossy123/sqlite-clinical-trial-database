# Clinical Trial Database (SQLite)

SQLite database implementation of a university assignment for modeling clinical trials, medicines, patients, and participation relationships using relational design, integrity constraints, and sample data.

## Overview

This repository contains an SQLite implementation of a relational database for a clinical trial scenario. The database models:

- clinical trials (`dokimi`)
- medicines (`farmako`)
- patients (`patient`)
- medicine ingredients (`systatika_farmakou`)
- patient participation in trials (`symmetexei`)
- which medicines are examined in which trials (`exetazetai`)

The project was created as part of a university database assignment and focuses on:

- relational schema construction
- primary and foreign key design
- cascade behavior for referential integrity
- sample data insertion
- basic data validation with `CHECK` constraints

## Repository Structure

```text
.
├── sqlite_Exercise3.sql   # Main SQLite script
└── README.md                      # Project documentation
```

## Database Schema

The schema includes six tables.

### 1. `dokimi`
Stores information about each clinical trial.

Fields:
- `id_test` — unique trial identifier
- `xwra` — country
- `polh` — city
- `ekkinhsh` — start datetime
- `oloklhrwsh` — completion datetime

Constraints:
- primary key on `id_test`
- `CHECK` constraint to ensure completion is not earlier than start

### 2. `farmako`
Stores medicine data.

Fields:
- `id_med` — unique medicine identifier
- `kataskeuasths` — manufacturer
- `typos` — medicine type/code

Constraints:
- primary key on `id_med`

### 3. `patient`
Stores patient information.

Fields:
- `id_patient` — unique patient identifier
- `name` — patient name
- `fylo` — gender
- `year` — year value used in the assignment data
- `address` — address

Constraints:
- primary key on `id_patient`
- `CHECK (fylo IN ('M', 'F'))`

### 4. `systatika_farmakou`
Stores ingredients of each medicine.

Fields:
- `id_med_S` — medicine identifier
- `systatika` — ingredient name

Constraints:
- composite primary key on `(id_med_S, systatika)`
- foreign key to `farmako(id_med)`
- `ON UPDATE CASCADE`
- `ON DELETE CASCADE`

### 5. `symmetexei`
Associative table for patient participation in a clinical trial.

Fields:
- `test_res` — test result
- `id_test_part` — trial identifier
- `id_patient_part` — patient identifier

Constraints:
- composite primary key on `(id_test_part, id_patient_part)`
- foreign key to `dokimi(id_test)` with cascade actions
- foreign key to `patient(id_patient)` with cascade actions
- `CHECK (test_res IN (0, 1))`

### 6. `exetazetai`
Associative table linking medicines and trials.

Fields:
- `id_med_t` — medicine identifier
- `id_test_t` — trial identifier

Constraints:
- composite primary key on `(id_test_t, id_med_t)`
- foreign key to `dokimi(id_test)` with cascade actions
- foreign key to `farmako(id_med)` with cascade actions

## Why SQLite

This implementation uses SQLite because it is:

- lightweight
- easy to test locally
- appropriate for small academic projects
- ideal for practicing schema creation and relational constraints

To ensure foreign keys are enforced, the script explicitly enables them with:

```sql
PRAGMA foreign_keys = ON;
```

## Features

- complete relational schema in SQLite
- primary keys and composite keys
- foreign key constraints with cascading updates/deletes
- sample records for every table
- validation through `CHECK` constraints
- simple inspection queries with `SELECT *`

## How to Run

### Option 1: SQLite command line

```bash
sqlite3 clinical_trials.db < sqlite_askisi3_corrected.sql
```

### Option 2: Open SQLite shell manually

```bash
sqlite3 clinical_trials.db
```

Then run:

```sql
.read sqlite_askisi3_corrected.sql
```

## Example Queries

After loading the script, you can inspect the data with:

```sql
SELECT * FROM farmako;
SELECT * FROM dokimi;
SELECT * FROM patient;
SELECT * FROM systatika_farmakou;
SELECT * FROM symmetexei;
SELECT * FROM exetazetai;
```

You can also try relational queries such as:

```sql
-- Trials and the medicines examined in them
SELECT d.id_test, d.xwra, d.polh, e.id_med_t
FROM dokimi d
JOIN exetazetai e ON d.id_test = e.id_test_t;
```

```sql
-- Patients participating in trials
SELECT p.id_patient, p.name, s.id_test_part, s.test_res
FROM patient p
JOIN symmetexei s ON p.id_patient = s.id_patient_part;
```

```sql
-- Ingredients for each medicine
SELECT f.id_med, f.kataskeuasths, sf.systatika
FROM farmako f
JOIN systatika_farmakou sf ON f.id_med = sf.id_med_S;
```

## Notes

- The script is written with Greek transliterated table and column names to stay consistent with the original assignment.
- The schema reflects the assignment requirements and not a production-grade medical system.
- Some attribute names and values are intentionally simple because the main goal is database modeling practice.


