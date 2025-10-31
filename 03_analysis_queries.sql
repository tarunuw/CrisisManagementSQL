-- Query 1: Top 3 Most Severe Crises by Affected Population
WITH CrisisImpact AS (
    SELECT 
        C.CrisisID, C.CrisisName, C.Severity, A.RegionName,
        SUM(A.TotalAffected) AS TotalPopulationAffected,
        RANK() OVER (ORDER BY C.Severity DESC, SUM(A.TotalAffected) DESC) AS CrisisRank
    FROM CrisisEvents C
    JOIN AffectedArea AA ON C.CrisisID = AA.CrisisID
    JOIN AffectedRegions A ON AA.RegionID = A.RegionID
    GROUP BY C.CrisisID, C.CrisisName, C.Severity, A.RegionName
)
SELECT *
FROM CrisisImpact
WHERE CrisisRank <= 3;
GO