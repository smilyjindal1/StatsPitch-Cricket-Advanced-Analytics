
-- =====================================================
-- STATSPITCH: CRICKET ANALYTICS REPORT
-- WEEK 4 - SQL ANALYSIS
-- Database: SQLite
-- =====================================================


-- QUESTION 1:
-- Who are the top 10 run scorers?

SELECT
    batsman,
    SUM(batsman_runs) AS total_runs
FROM deliveries
GROUP BY batsman
ORDER BY total_runs DESC
LIMIT 10;


-- QUESTION 2:
-- Which batters have the highest strike rates?

SELECT
    batsman,
    SUM(batsman_runs) AS total_runs,
    SUM(CASE WHEN wide_runs = 0 THEN 1 ELSE 0 END)
        AS balls_faced,
    ROUND(
        SUM(batsman_runs) * 100.0 /
        NULLIF(
            SUM(CASE WHEN wide_runs = 0 THEN 1 ELSE 0 END),
            0
        ), 2
    ) AS strike_rate
FROM deliveries
GROUP BY batsman
HAVING balls_faced >= 100
ORDER BY strike_rate DESC
LIMIT 10;


-- QUESTION 3:
-- Who are the top 10 wicket-taking bowlers?

SELECT
    bowler,
    COUNT(player_dismissed) AS wickets
FROM deliveries
WHERE player_dismissed IS NOT NULL
  AND dismissal_kind NOT IN (
      'run out',
      'retired hurt',
      'obstructing the field',
      'retired out'
  )
GROUP BY bowler
ORDER BY wickets DESC
LIMIT 10;


-- QUESTION 4:
-- Which bowlers have the best economy rates?

SELECT
    bowler,
    SUM(
        total_runs - bye_runs - legbye_runs - penalty_runs
    ) AS runs_conceded,

    SUM(
        CASE
            WHEN wide_runs = 0 AND noball_runs = 0
            THEN 1 ELSE 0
        END
    ) AS legal_balls,

    ROUND(
        SUM(
            total_runs - bye_runs - legbye_runs - penalty_runs
        ) * 6.0 /
        NULLIF(
            SUM(
                CASE
                    WHEN wide_runs = 0 AND noball_runs = 0
                    THEN 1 ELSE 0
                END
            ), 0
        ), 2
    ) AS economy_rate

FROM deliveries
GROUP BY bowler
HAVING legal_balls >= 60
ORDER BY economy_rate ASC
LIMIT 10;


-- QUESTION 5:
-- Which matches had the highest total scores?

SELECT
    match_id,
    SUM(total_runs) AS total_match_runs
FROM deliveries
GROUP BY match_id
ORDER BY total_match_runs DESC
LIMIT 10;


-- QUESTION 6:
-- Which teams scored the most runs?

SELECT
    batting_team,
    SUM(total_runs) AS total_runs
FROM deliveries
GROUP BY batting_team
ORDER BY total_runs DESC;


-- QUESTION 7:
-- Which teams scored the most runs in death overs?

SELECT
    batting_team,
    SUM(total_runs) AS death_over_runs
FROM deliveries
WHERE CAST("over" AS INTEGER) BETWEEN 16 AND 20
GROUP BY batting_team
ORDER BY death_over_runs DESC;


-- QUESTION 8:
-- Which batters hit the most boundaries?

SELECT
    batsman,
    SUM(CASE WHEN batsman_runs = 4 THEN 1 ELSE 0 END)
        AS fours,
    SUM(CASE WHEN batsman_runs = 6 THEN 1 ELSE 0 END)
        AS sixes,
    SUM(CASE WHEN batsman_runs IN (4, 6) THEN 1 ELSE 0 END)
        AS total_boundaries
FROM deliveries
GROUP BY batsman
ORDER BY total_boundaries DESC
LIMIT 10;


-- QUESTION 9:
-- Which bowlers conceded the most extra runs?

SELECT
    bowler,
    SUM(wide_runs) AS wides,
    SUM(noball_runs) AS no_balls,
    SUM(bye_runs) AS byes,
    SUM(legbye_runs) AS leg_byes,
    SUM(extra_runs) AS total_extras
FROM deliveries
GROUP BY bowler
ORDER BY total_extras DESC
LIMIT 10;


-- QUESTION 10:
-- Which bowlers took the most wickets by dismissal type?

SELECT
    bowler,
    dismissal_kind,
    COUNT(*) AS wickets
FROM deliveries
WHERE player_dismissed IS NOT NULL
  AND dismissal_kind IS NOT NULL
GROUP BY bowler, dismissal_kind
ORDER BY wickets DESC
LIMIT 15;


-- =====================================================
-- END OF WEEK 4 SQL ANALYTICS
-- =====================================================
