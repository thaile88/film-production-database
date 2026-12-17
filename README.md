[README.md](https://github.com/user-attachments/files/36518521/README.md)
# Film Production & Streaming Management Database System

**Relational Database Design | MySQL | ERD | SQL**

## Overview
An academic relational database project designed to organize film production, cast and director assignments, genres, streaming releases, episode information, user viewing activity, and film reviews. The database is named `FilmProductionDB`.

## Project Objectives
- Design a relational schema for film production and streaming data.
- Model many-to-many relationships using junction tables.
- Define primary keys, foreign keys, and business constraints.
- Populate tables with sample records and run analytical SQL queries.

## Database Design
The project report documents **14 tables**: `PRODUCTION_COMPANY`, `DIRECTOR`, `ACTOR`, `GENRE`, `STREAMING_PLATFORM`, `USER`, `FILM`, `EPISODE`, `FILM_DIRECTOR`, `FILM_CAST`, `FILM_GENRE`, `STREAMING_RELEASE`, `USER_WATCH`, and `USER_REVIEW`.

See [`diagrams/database_erd.png`](diagrams/database_erd.png) for the editable entity relationship diagram and [`reports/Film Production and Streaming Management Database System.pdf`](reports/Film Production and Streaming Management Database System.pdf) for the detailed data dictionary, design decisions, and results.

## SQL Analysis
The report includes five analytical SQL queries covering release-year trends, director participation, and film budgets, among other questions. The original queries are collected in [`sql/02_analysis_queries.sql`](sql/02_analysis_queries.sql).

## Repository Structure

```text
film-production-database/
├── data/
│   ├── FilmProductionDB_Template.xlsx
│   └── PROJECT_INFO.xlsx
├── diagrams/
│   └── database_erd.drawio
├── reports/
│   └── final_report.docx
├── sql/
│   ├── 01_create_and_populate_database.sql
│   └── 02_analysis_queries.sql
└── README.md
```

## How to Use
1. Install MySQL and open MySQL Workbench (or another MySQL client).
2. Review and execute `sql/01_create_and_populate_database.sql` in order. This script was extracted from the report appendix and has **not** been independently tested on a live MySQL server.
3. Run the statements in `sql/02_analysis_queries.sql` to explore the sample database.
4. Open the `.drawio` file in diagrams.net to inspect or edit the ERD.

## Notes and Limitations
- This is an academic prototype, not a production authentication or streaming platform.
- Sample `USER` records may contain illustrative email/password fields. **Do not reuse these values as credentials or treat the password design as secure.**
- Validate schema execution and referential integrity before claiming full reproducibility.
- The project was completed as a group assignment; credit team contributions accurately when presenting it in a portfolio.
