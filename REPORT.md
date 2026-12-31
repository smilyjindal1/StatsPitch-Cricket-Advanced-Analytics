# StatsPitch – Cricket Advanced Analytics

## Week 4: Cricket Analytics Report

A SQL-based cricket analytics project developed as part of the SkillMe Remote SQL & Databases Internship.

This project analyses cricket match and ball-by-ball delivery data using SQLite and SQL queries to identify batting performance, bowling performance, team trends, and match insights.

## Project Objectives

- Answer 10 interesting cricket analytics questions using SQL.
- Reuse views created during Week 3.
- Analyse batting and bowling statistics.
- Generate meaningful insights from cricket data.
- Document queries and their results.

## Technologies Used

- SQLite
- SQL
- DB Browser for SQLite
- GitHub
- Python / Streamlit (optional)

## Repository Structure

```text
StatsPitch-Cricket-Advanced-Analytics/
│
├── README.md
├── REPORT.md
├── report.sql
├── week3_advanced_stats.sql
├── screenshots/
│   ├── query_outputs/
│   └── ER_Diagram.png
└──
```

*Adjust the screenshots paths above if your actual folder structure is different.*

## Database Tables

The project database includes:

- `matches`
- `deliveries`
- `players`
- `teams`
- `staging_deliveries`

## Week 3 Views Reused

- `batting_summary`
- `bowling_summary`

## Cricket Analytics Questions

The project answers 10 questions, including:

1. Top 10 run scorers.
2. Players with the best strike rates.
3. Players who faced the most balls.
4. Best bowling economy rates.
5. Leading wicket takers.
6. Team performance analysis.
7. Venue-based match analysis.
8. Season-wise match analysis.
9. Player performance trends.
10. Death-over batting performance.

## How to Run the Project

1. Clone or download this repository.
2. Open the SQLite database using DB Browser for SQLite.
3. Verify that the required tables are available.
4. Execute the Week 3 SQL file first to create the summary views.
5. Open `report.sql`.
6. Execute the Week 4 queries.
7. Check the query outputs.
8. Refer to `REPORT.md` for the questions and findings.

## Project Documentation

- **SQL Queries:** `report.sql`
- **Analysis and Insights:** `REPORT.md`
- **Previous Week SQL:** `week3_advanced_stats.sql`
- **Screenshots and ER Diagram:** `screenshots/`

## Key Learning Outcomes

- Writing analytical SQL queries.
- Using aggregate functions and grouping.
- Applying joins and subqueries.
- Creating and reusing SQL views.
- Analysing cricket datasets.
- Documenting database projects using GitHub.

## Internship

**Program:** SkillMe Remote SQL & Databases Internship  
**Project:** Week 4 – Cricket Analytics Report

---

*This project demonstrates practical SQL skills through cricket data analysis and reporting.*
