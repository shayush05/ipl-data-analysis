-- IPL Data Analysis SQL Queries (2008-2026)

-- 1. Top Chasing Venues (Min 25 Decided Matches)
SELECT
    venue,
    city,
    COUNT(*) AS total_matches,
    SUM(CASE WHEN result_type = 'wickets' THEN 1 ELSE 0 END) AS chasing_wins,
    SUM(CASE WHEN result_type = 'runs' THEN 1 ELSE 0 END) AS defending_wins,
    ROUND(100.0 * SUM(CASE WHEN result_type = 'wickets' THEN 1 ELSE 0 END) / COUNT(*), 2) AS chasing_win_pct
FROM matches
WHERE result_type IN ('runs', 'wickets')
GROUP BY venue, city
HAVING COUNT(*) >= 25
ORDER BY chasing_win_pct DESC
LIMIT 10;

-- 2. Best Death-Over Batters (Overs 16-20, Min 300 Balls)
SELECT
    batter,
    COUNT(*) AS balls_faced,
    SUM(runs_batter) AS runs,
    SUM(is_four) AS fours,
    SUM(is_six) AS sixes,
    ROUND(100.0 * SUM(runs_batter) / COUNT(*), 2) AS strike_rate
FROM deliveries
WHERE match_phase = 'Death Overs (16-20)'
GROUP BY batter
HAVING COUNT(*) >= 300
ORDER BY strike_rate DESC
LIMIT 10;

-- 3. Most Economical Death-Over Bowlers (Window Function RANK)
SELECT
    RANK() OVER (ORDER BY ROUND(SUM(runs_total) / (COUNT(*) / 6.0), 2) ASC) AS economy_rank,
    bowler,
    COUNT(*) AS balls_bowled,
    SUM(runs_total) AS runs_conceded,
    ROUND(SUM(runs_total) / (COUNT(*) / 6.0), 2) AS economy_rate,
    ROUND(100.0 * SUM(is_dot_ball) / COUNT(*), 2) AS dot_ball_pct
FROM deliveries
WHERE match_phase = 'Death Overs (16-20)'
GROUP BY bowler
HAVING COUNT(*) >= 300
ORDER BY economy_rate ASC
LIMIT 10;

-- 4. Impact Player Rule Scoring Comparison (CTE)
WITH first_innings AS (
    SELECT
        season,
        match_id,
        SUM(runs_total) AS innings_score,
        SUM(is_six) AS total_sixes
    FROM deliveries
    WHERE innings = 1
    GROUP BY season, match_id
)
SELECT
    CASE
        WHEN season BETWEEN 2018 AND 2022 THEN '2018-2022 (Before Impact Rule)'
        WHEN season BETWEEN 2023 AND 2026 THEN '2023-2026 (Impact Player Era)'
    END AS era,
    COUNT(*) AS matches,
    ROUND(AVG(innings_score), 1) AS avg_first_innings_score,
    ROUND(AVG(total_sixes), 1) AS avg_sixes_per_innings
FROM first_innings
WHERE season >= 2018
GROUP BY era;

-- 5. Recent Season Team Run & Boundary Totals (JOIN)
SELECT
    m.season,
    d.batting_team,
    COUNT(DISTINCT d.match_id) AS matches_played,
    SUM(d.runs_total) AS total_runs,
    SUM(d.is_boundary) AS total_boundaries
FROM deliveries d
JOIN matches m ON d.match_id = m.match_id
WHERE m.season >= 2024
GROUP BY m.season, d.batting_team
ORDER BY m.season DESC, total_runs DESC
LIMIT 10;

