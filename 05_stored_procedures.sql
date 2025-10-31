CREATE PROCEDURE GetCrisisResponseSummary
    @CrisisID INT
AS
BEGIN
    WITH ResponseSummary AS (
        SELECT 
            C.CrisisName, H.OrgName, R.ActivityDescription, R.ImplementationDate, R.ResponseUrgency,
            DATEDIFF(DAY, C.StartDate, R.ImplementationDate) AS DaysToRespond,
            COUNT(R.ResponseID) OVER (PARTITION BY R.OrgID) AS TotalResponsesByOrg,
            (SELECT SUM(FundAmount) FROM ResourceAllocations RA 
             WHERE RA.OrgID = H.OrgID AND RA.CrisisID = C.CrisisID) AS TotalFundsAllocated
        FROM ResponseActivities R
        JOIN HumanitarianOrganizations H ON R.OrgID = H.OrgID
        JOIN CrisisEvents C ON R.CrisisID = C.CrisisID
        WHERE R.CrisisID = @CrisisID
    )
    SELECT RS.*
    FROM ResponseSummary RS
    ORDER BY DaysToRespond ASC, ResponseUrgency DESC;
END;
GO