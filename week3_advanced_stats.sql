
-- =====================================================
-- STATSPITCH - WEEK 3
-- Advanced Stats with CTEs, Views and Indexes
-- Database: SQLite
-- =====================================================

-- 1. BATTING STRIKE RATE USING CTE

WITH batter_stats AS (
    SELECT
        batsman AS player_name,
        SUM(CAST(batsman_runs AS INTEGER)) AS total_runs,
        SUM(
            CASE
                WHEN CAST(wide_runs AS INTEGER) = 0
                THEN 1 ELSE 0
            END
        ) AS balls_faced
    FROM staging_deliveries
    GROUP BY batsman
),
strike_rates AS (
    SELECT
        player_name,
        total_runs,
        balls_faced,
        ROUND(
            total_runs * 100.0 / NULLIF(balls_faced, 0),
            2
        ) AS strike_rate
    FROM batter_stats
)
SELECT *
FROM strike_rates
ORDER BY strike_rate DESC;


-- 2. BOWLER ECONOMY RATE USING CTE

WITH bowler_stats AS (
    SELECT
        bowler AS player_name,

        SUM(
            CAST(total_runs AS INTEGER)
            - CAST(bye_runs AS INTEGER)
            - CAST(legbye_runs AS INTEGER)
            - CAST(penalty_runs AS INTEGER)
        ) AS runs_conceded,

        SUM(
            CASE
                WHEN CAST(wide_runs AS INTEGER) = 0
                 AND CAST(noball_runs AS INTEGER) = 0
                THEN 1 ELSE 0
            END
        ) AS legal_balls

    FROM staging_deliveries
    GROUP BY bowler
)
SELECT
    player_name,
    runs_conceded,
    legal_balls,
    ROUND(legal_balls / 6.0, 2) AS overs_bowled,
    ROUND(
        runs_conceded * 6.0 / NULLIF(legal_balls, 0),
        2
    ) AS economy_rate
FROM bowler_stats
ORDER BY economy_rate ASC;


-- 3. BATTERS ABOVE OVERALL AVERAGE STRIKE RATE

WITH batter_stats AS (
    SELECT
        batsman AS player_name,
        SUM(CAST(batsman_runs AS INTEGER)) AS total_runs,
        SUM(
            CASE
                WHEN CAST(wide_runs AS INTEGER) = 0
                THEN 1 ELSE 0
            END
        ) AS balls_faced
    FROM staging_deliveries
    GROUP BY batsman
),
strike_rates AS (
    SELECT
        player_name,
        total_runs,
        balls_faced,
        total_runs * 100.0 / NULLIF(balls_faced, 0)
            AS strike_rate
    FROM batter_stats
)
SELECT *
FROM strike_rates
WHERE strike_rate > (
    SELECT AVG(strike_rate)
    FROM strike_rates
    WHERE strike_rate IS NOT NULL
)
ORDER BY strike_rate DESC;


-- 4. CREATE BATTING SUMMARY VIEW

DROP VIEW IF EXISTS batting_summary;

CREATE VIEW batting_summary AS
SELECT
    batsman AS player_name,
    SUM(CAST(batsman_runs AS INTEGER)) AS total_runs,

    SUM(
        CASE
            WHEN CAST(wide_runs AS INTEGER) = 0
            THEN 1 ELSE 0
        END
    ) AS balls_faced,

    ROUND(
        SUM(CAST(batsman_runs AS INTEGER)) * 100.0 /
        NULLIF(
            SUM(
                CASE
                    WHEN CAST(wide_runs AS INTEGER) = 0
                    THEN 1 ELSE 0
                END
            ), 0
        ),
        2
    ) AS strike_rate

FROM staging_deliveries
GROUP BY batsman;


-- 5. CREATE BOWLING SUMMARY VIEW

DROP VIEW IF EXISTS bowling_summary;

CREATE VIEW bowling_summary AS
SELECT
    bowler AS player_name,

    SUM(
        CAST(total_runs AS INTEGER)
        - CAST(bye_runs AS INTEGER)
        - CAST(legbye_runs AS INTEGER)
        - CAST(penalty_runs AS INTEGER)
    ) AS runs_conceded,

    SUM(
        CASE
            WHEN CAST(wide_runs AS INTEGER) = 0
             AND CAST(noball_runs AS INTEGER) = 0
            THEN 1 ELSE 0
        END
    ) AS legal_balls,

    ROUND(
        SUM(
            CASE
                WHEN CAST(wide_runs AS INTEGER) = 0
                 AND CAST(noball_runs AS INTEGER) = 0
                THEN 1 ELSE 0
            END
        ) / 6.0,
        2
    ) AS overs_bowled,

    ROUND(
        SUM(
            CAST(total_runs AS INTEGER)
            - CAST(bye_runs AS INTEGER)
            - CAST(legbye_runs AS INTEGER)
            - CAST(penalty_runs AS INTEGER)
        ) * 6.0 /
        NULLIF(
            SUM(
                CASE
                    WHEN CAST(wide_runs AS INTEGER) = 0
                     AND CAST(noball_runs AS INTEGER) = 0
                    THEN 1 ELSE 0
                END
            ), 0
        ),
        2
    ) AS economy_rate

FROM staging_deliveries
GROUP BY bowler;


-- 6. CHECK BOTH VIEWS

SELECT * FROM batting_summary
ORDER BY total_runs DESC;

SELECT * FROM bowling_summary
ORDER BY economy_rate ASC;


-- 7. CHECK QUERY PLAN BEFORE INDEX

EXPLAIN QUERY PLAN
SELECT *
FROM deliveries
WHERE match_id = 1;


-- 8. CREATE INDEX

CREATE INDEX IF NOT EXISTS idx_deliveries_match_id
ON deliveries(match_id);


-- 9. CHECK QUERY PLAN AFTER INDEX

EXPLAIN QUERY PLAN
SELECT *
FROM deliveries
WHERE match_id = 1;


-- 10. CHECK INDEX

PRAGMA index_list('deliveries');


-- 11. VERIFY FIVE BATTERS

SELECT *
FROM batting_summary
WHERE total_runs > 0
ORDER BY total_runs DESC
LIMIT 5;


-- 12. VERIFY FIVE BOWLERS

SELECT *
FROM bowling_summary
WHERE legal_balls > 0
ORDER BY legal_balls DESC
LIMIT 5;
