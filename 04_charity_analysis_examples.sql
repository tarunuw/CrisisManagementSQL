-- 1) Identify eligible cities with 20+ charities
WITH EligibleCities AS (
    SELECT location_id
    FROM Charities
    GROUP BY location_id
    HAVING COUNT(*) >= 20
),
RankedCharities AS (
    SELECT 
        l.city,
        c.charity_name,
        ROW_NUMBER() OVER (PARTITION BY c.location_id ORDER BY cp.total_contributions DESC) AS charity_rank,
        CASE WHEN c.charity_name LIKE '%Community%' OR c.charity_name LIKE '%Communities%' THEN 1 ELSE 0 END AS is_community
    FROM Charities c
    JOIN EligibleCities ec ON c.location_id = ec.location_id
    JOIN Locations l ON c.location_id = l.location_id
    JOIN CharityPerformance cp ON c.charity_id = cp.charity_id
)
SELECT
    city,
    charity_name,
    charity_rank,
    CASE
        WHEN is_community = 1 AND charity_rank > 1 THEN charity_rank - 1
        ELSE charity_rank
    END AS correct_charity_rank
FROM RankedCharities
ORDER BY city, charity_rank;