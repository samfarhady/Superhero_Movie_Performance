-- Find the average Rotten Tomatoes score for every decade of film -- 
SELECT FLOOR(EXTRACT(YEAR FROM "U.S. Release Date")/10) * 10 AS decade, 
COUNT(*) AS movies_in_decade,
ROUND(AVG("RT Score"),1) AS average_rt_score
FROM superhero_movies 
GROUP BY decade
ORDER BY average_rt_score DESC;

-- Compare the average Rotten Tomatoes score for movies that were financially successful vs financial flops --
SELECT "Break Even",
COUNT(*) AS total_movies,
ROUND(AVG("RT Score"),1) AS average_rt_score
FROM superhero_movies
GROUP BY "Break Even"
ORDER BY average_rt_score DESC;

-- Compare the average Rotten Tomatoes score, total inflation-adjusted box office gross and budget, and "Success/Flop" for MCU vs non-MCU superhero movies --
SELECT 
   "MCU",
   COUNT(*) AS total_movies,
   ROUND(AVG("RT Score"),1) AS average_rt_score,
   ROUND(AVG(CAST("Inflation Adjusted Worldwide Box Office" AS NUMERIC)), 2) AS avg_adj_box_office,
   ROUND(AVG(CAST("Inflation Adjusted Budget" AS NUMERIC)), 2) AS avg_adj_budget,
   COUNT(*) FILTER (WHERE "Break Even" = 'Success') AS successes,
   COUNT(*) FILTER (WHERE "Break Even" = 'Flop') AS flops,
   ROUND(100.0 * COUNT(*) FILTER (WHERE "Break Even" = 'Success') / COUNT(*), 1) AS success_rate_pct
FROM superhero_movies
GROUP BY "MCU"
ORDER BY "MCU" DESC;

-- Compare the different phases of the MCU in terms of average Rotten Tomatoes score, total inflation-adjusted box office gross and budget, and "Success/Flop" --
SELECT
    "Phase",
    COUNT(*) AS total_movies,
    ROUND(AVG("RT Score"),1) AS average_rt_score,
    ROUND(AVG(CAST("Inflation Adjusted Worldwide Box Office" AS NUMERIC)), 2) AS avg_adj_box_office,
    ROUND(AVG(CAST("Inflation Adjusted Budget" AS NUMERIC)), 2) AS avg_adj_budget,
    COUNT(*) FILTER (WHERE "Break Even" = 'Success') AS successes,
    COUNT(*) FILTER (WHERE "Break Even" = 'Flop') AS flops,
    ROUND(100.0 * COUNT(*) FILTER (WHERE "Break Even" = 'Success') / COUNT(*), 1) AS success_rate_pct
FROM superhero_movies
WHERE "MCU" = TRUE
GROUP BY "Phase"
ORDER BY "Phase" ASC;

-- Compare the different character/character subgroups in terms of average Rotten Tomatoes score, total inflation-adjusted box office gross and budget, and "Success/Flop" --
SELECT
    "Character Family",
    COUNT(*) AS total_movies,
    ROUND(AVG("RT Score"),1) AS average_rt_score,
    ROUND(AVG(CAST("Inflation Adjusted Worldwide Box Office" AS NUMERIC)), 2) AS avg_adj_box_office,
    ROUND(AVG(CAST("Inflation Adjusted Budget" AS NUMERIC)), 2) AS avg_adj_budget,
    COUNT(*) FILTER (WHERE "Break Even" = 'Success') AS successes,
    COUNT(*) FILTER (WHERE "Break Even" = 'Flop') AS flops,
    ROUND(100.0 * COUNT(*) FILTER (WHERE "Break Even" = 'Success') / COUNT(*), 1) AS success_rate_pct
FROM superhero_movies
GROUP BY "Character Family"
ORDER BY average_rt_score DESC;

-- Find the Pearson correlation coefficients for the following features -- 
WITH superhero_roi AS(
    SELECT 
        "Film",
        "RT Score",
        "Break Even",
        "Inflation Adjusted Worldwide Box Office",
        "2.5 x Adjusted Budget",
        (CAST("Inflation Adjusted Worldwide Box Office" AS NUMERIC) - CAST("2.5 x Adjusted Budget" AS NUMERIC))/CAST("2.5 x Adjusted Budget" AS NUMERIC) as studio_net_roi

    FROM superhero_movies
)
SELECT
    CORR("RT Score", studio_net_roi) AS rt_score_vs_roi,
    CORR("RT Score", "Inflation Adjusted Worldwide Box Office") AS rt_score_vs_box_office,
    CORR("2.5 x Adjusted Budget", "Inflation Adjusted Worldwide Box Office") AS be_rule_vs_box_office
FROM superhero_roi;

-- Split budgets into tiers and placements, then compare each tier with hit rate, average RT score, and ROI 
WITH budget_tiers AS (
    SELECT
        "Film",
        "RT Score",
        "Break Even",
        "Inflation Adjusted Budget",
        "Inflation Adjusted Worldwide Box Office",
        "2.5 x Adjusted Budget",
        CASE
            WHEN "Inflation Adjusted Budget" < 100000000 THEN 'Under $100M Budget'
            WHEN "Inflation Adjusted Budget" < 200000000 THEN '$100M-$199M Budget'
            WHEN "Inflation Adjusted Budget" < 300000000 THEN '$200M-$299M Budget'
            WHEN "Inflation Adjusted Budget" >= 300000000 THEN '$300M+ Budget'
            ELSE 'Unknown'
        END AS budget_ranges,
        CASE
            WHEN "Inflation Adjusted Budget" < 100000000 THEN 1
            WHEN "Inflation Adjusted Budget" < 200000000 THEN 2
            WHEN "Inflation Adjusted Budget" < 300000000 THEN 3
            WHEN "Inflation Adjusted Budget" >= 300000000 THEN 4
            ELSE 5
        END AS tier_order,
        (CAST("Inflation Adjusted Worldwide Box Office" AS NUMERIC) - CAST("2.5 x Adjusted Budget" AS NUMERIC))/CAST("2.5 x Adjusted Budget" AS NUMERIC) as studio_net_roi

    FROM superhero_movies
)
SELECT
    budget_ranges,
    COUNT(*) AS total_movies,
    ROUND(AVG("RT Score"),1) AS average_rt_score,
    ROUND(AVG(studio_net_roi), 2) AS avg_studio_net_roi,
    COUNT(*) FILTER (WHERE "Break Even" = 'Success') AS successes,
    COUNT(*) FILTER (WHERE "Break Even" = 'Flop') AS flops,
    ROUND(100.0 * COUNT(*) FILTER (WHERE "Break Even" = 'Success') / COUNT(*), 1) AS success_rate_pct
FROM budget_tiers
GROUP BY budget_ranges, tier_order
ORDER BY tier_order ASC;

-- The ten highest ROI superhero movies of all-tim
SELECT "Film", 
(CAST("Inflation Adjusted Worldwide Box Office" AS NUMERIC) - CAST("2.5 x Adjusted Budget" AS NUMERIC))/CAST("2.5 x Adjusted Budget" AS NUMERIC) as studio_net_roi
FROM superhero_movies
ORDER BY studio_net_roi DESC
LIMIT 10;

-- The ten most financially successful films that scored below a 60% on Rotten Tomatoes
SELECT "Film", 
"RT Score",
EXTRACT(YEAR FROM "U.S. Release Date") AS release_year,
(CAST("Inflation Adjusted Worldwide Box Office" AS NUMERIC) - CAST("2.5 x Adjusted Budget" AS NUMERIC))/CAST("2.5 x Adjusted Budget" AS NUMERIC) as studio_net_roi
FROM superhero_movies
WHERE "Break Even" = 'Success' AND "RT Score" < 60
ORDER BY studio_net_roi DESC
LIMIT 10;

-- The ten biggest financial flops among films that scored above a 75% on Rotten Tomatoes
SELECT "Film", 
"RT Score",
EXTRACT(YEAR FROM "U.S. Release Date") AS release_year,
(CAST("Inflation Adjusted Worldwide Box Office" AS NUMERIC) - CAST("2.5 x Adjusted Budget" AS NUMERIC))/CAST("2.5 x Adjusted Budget" AS NUMERIC) as studio_net_roi
FROM superhero_movies
WHERE "Break Even" = 'Flop' AND "RT Score" > 75
ORDER BY studio_net_roi ASC
LIMIT 10;


WITH year_over_year_lag AS (




)