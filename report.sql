
-- ============================================
-- StatsPitch: Cricket Analytics Report
-- Week 4 - SkillMe SQL Internship
-- Database: SQLite
-- ============================================

-- Q1. Top 10 run scorers

SELECT player_name, total_runs, balls_faced, strike_rate
FROM batting_summary
ORDER BY total_runs DESC
LIMIT 10;


-- Q2. Top 10 players by strike rate
-- Minimum 100 balls faced

SELECT player_name, total_runs, balls_faced, strike_rate
FROM batting_summary
WHERE balls_faced >= 100
ORDER BY strike_rate DESC
LIMIT 10;


-- Q3. Players who faced the most balls

SELECT player_name, balls_faced, total_runs, strike_rate
FROM batting_summary
ORDER BY balls_faced DESC
LIMIT 10;


-- Q4. Best bowling economy
-- Minimum 120 legal balls

SELECT player_name, runs_conceded,
       legal_balls, economy_rate
FROM bowling_summary
WHERE legal_balls >= 120
ORDER BY economy_rate ASC
LIMIT 10;


-- Q5. Top 10 wicket-taking bowlers

SELECT
    bowler AS player_name,
    COUNT(*) AS wickets
FROM deliveries
WHERE player_dismissed IS NOT NULL
AND LOWER(dismissal_kind) NOT IN (
    'run out',
    'retired hurt',
    'retired out',
    'obstructing the field'
)
GROUP BY bowler
ORDER BY wickets DESC
LIMIT 10;


-- Q6. Highest scoring venues

SELECT
    m.venue,
    COUNT(DISTINCT m.id) AS matches_played,
    ROUND(SUM(d.total_runs) * 1.0 /
          COUNT(DISTINCT m.id), 2) AS average_match_runs
FROM matches m
JOIN deliveries d ON m.id = d.match_id
GROUP BY m.venue
ORDER BY average_match_runs DESC
LIMIT 10;


-- Q7. Does winning the toss help teams win?

SELECT
    COUNT(*) AS total_matches,
    SUM(CASE WHEN toss_winner = winner
        THEN 1 ELSE 0 END) AS toss_and_match_wins,
    ROUND(
        100.0 * SUM(CASE WHEN toss_winner = winner
        THEN 1 ELSE 0 END) / COUNT(*), 2
    ) AS toss_win_percentage
FROM matches
WHERE winner IS NOT NULL
AND toss_winner IS NOT NULL;


-- Q8. Most successful teams

SELECT
    winner AS team_name,
    COUNT(*) AS total_wins
FROM matches
WHERE winner IS NOT NULL
GROUP BY winner
ORDER BY total_wins DESC
LIMIT 10;


-- Q9. Top run scorers by season

SELECT
    m.season,
    d.batsman AS player_name,
    SUM(d.batsman_runs) AS total_runs
FROM matches m
JOIN deliveries d ON m.id = d.match_id
GROUP BY m.season, d.batsman
ORDER BY m.season, total_runs DESC;


-- Q10. Best death-over wicket takers
-- Death overs: 16 to 20

SELECT
    bowler AS player_name,
    COUNT(*) AS wickets
FROM deliveries
WHERE "over" >= 16
AND player_dismissed IS NOT NULL
AND LOWER(dismissal_kind) NOT IN (
    'run out',
    'retired hurt',
    'retired out',
    'obstructing the field'
)
GROUP BY bowler
ORDER BY wickets DESC
LIMIT 10;


-- ============================================
-- END OF WEEK 4 ANALYTICS REPORT
-- ============================================
