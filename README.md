
# Week 3: Advanced Stats with CTEs, Views and Indexes

## Objective
Calculate advanced IPL cricket statistics using SQLite.

## Concepts Implemented

1. Common Table Expressions (CTEs)
2. Subqueries
3. Strike Rate Calculation
4. Bowler Economy Rate
5. SQL Views
6. Database Indexing
7. EXPLAIN QUERY PLAN
8. NULLIF() to prevent division by zero

## Batting Statistics

Calculated:
- Total runs
- Balls faced
- Strike rate

Formula:
Strike Rate = (Runs / Balls Faced) * 100

## Bowling Statistics

Calculated:
- Runs conceded
- Legal balls
- Overs bowled
- Economy rate

Formula:
Economy Rate = Runs Conceded / Overs Bowled

## Views Created

- batting_summary
- bowling_summary

## Performance Optimization

Created an index on:

deliveries(match_id)

Used EXPLAIN QUERY PLAN to compare query execution plans before and after indexing.

Execution time and query plan screenshots are included in the screenshots folder.

## Learning Outcome

Learned to calculate advanced cricket statistics,
create reusable SQL views, write CTEs and optimize
database queries using indexes.
