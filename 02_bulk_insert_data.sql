-- Bulk Insert for CrisisEvents
BULK INSERT CrisisEvents
FROM 'C:\Users\<YourName>\Downloads\CrisisEvents.csv'
WITH (
    FORMAT = 'CSV',
    FIRSTROW = 2,
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '\n'
);
GO

-- Repeat similar inserts for other tables below
BULK INSERT AffectedRegions FROM 'C:\Users\<YourName>\Downloads\AffectedRegions.csv' WITH (FORMAT = 'CSV', FIRSTROW = 2, FIELDTERMINATOR = ',', ROWTERMINATOR = '\n');
BULK INSERT HumanitarianOrganizations FROM 'C:\Users\<YourName>\Downloads\HumanitarianOrganizations.csv' WITH (FORMAT = 'CSV', FIRSTROW = 2, FIELDTERMINATOR = ',', ROWTERMINATOR = '\n');
BULK INSERT ResourceAllocations FROM 'C:\Users\<YourName>\Downloads\ResourceAllocations.csv' WITH (FORMAT = 'CSV', FIRSTROW = 2, FIELDTERMINATOR = ',', ROWTERMINATOR = '\n');
BULK INSERT AffectedArea FROM 'C:\Users\<YourName>\Downloads\AffectedArea.csv' WITH (FORMAT = 'CSV', FIRSTROW = 2, FIELDTERMINATOR = ',', ROWTERMINATOR = '\n');
BULK INSERT ResponseActivities FROM 'C:\Users\<YourName>\Downloads\ResponseActivities.csv' WITH (FORMAT = 'CSV', FIRSTROW = 2, FIELDTERMINATOR = ',', ROWTERMINATOR = '\n');
BULK INSERT TemporalData FROM 'C:\Users\<YourName>\Downloads\TemporalData.csv' WITH (FORMAT = 'CSV', FIRSTROW = 2, FIELDTERMINATOR = ',', ROWTERMINATOR = '\n');
GO