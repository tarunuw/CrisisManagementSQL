-- Create the main database
CREATE DATABASE CrisisManagement;
GO
USE CrisisManagement;
GO

-- Drop existing tables if they exist (for clean re-runs)
DROP TABLE IF EXISTS TemporalData;
DROP TABLE IF EXISTS ResponseActivities;
DROP TABLE IF EXISTS AffectedArea;
DROP TABLE IF EXISTS ResourceAllocations;
DROP TABLE IF EXISTS HumanitarianOrganizations;
DROP TABLE IF EXISTS AffectedRegions;
DROP TABLE IF EXISTS CrisisEvents;
GO

/*******************************************************************************************
* 1) Core Tables
*******************************************************************************************/

-- CrisisEvents: Stores main crisis details
CREATE TABLE CrisisEvents (
    CrisisID INT IDENTITY(1,1) PRIMARY KEY,
    CrisisName VARCHAR(255) NOT NULL,
    Nature VARCHAR(100) NOT NULL,
    Severity INT NOT NULL CHECK (Severity BETWEEN 1 AND 10),
    StartDate DATE NOT NULL,
    EndDate DATE NULL CHECK (EndDate >= StartDate)
);
GO

-- AffectedRegions: Defines geographic areas impacted
CREATE TABLE AffectedRegions (
    RegionID INT IDENTITY(1,1) PRIMARY KEY,
    RegionName VARCHAR(255) NOT NULL,
    Country VARCHAR(100) NOT NULL,
    PopulationAffected INT NOT NULL CHECK (PopulationAffected >= 0)
);
GO

-- HumanitarianOrganizations: Tracks organizations providing aid
CREATE TABLE HumanitarianOrganizations (
    OrgID INT IDENTITY(1,1) PRIMARY KEY,
    OrgName VARCHAR(255) NOT NULL,
    Type VARCHAR(100) NOT NULL,
    ContactInfo VARCHAR(255) NOT NULL,
    AreasOfOperation TEXT NULL
);
GO

-- ResourceAllocations: Financial and supply resource distributions
CREATE TABLE ResourceAllocations (
    AllocationID INT IDENTITY(1,1) PRIMARY KEY,
    CrisisID INT NOT NULL,
    OrgID INT NOT NULL,
    FundAmount DECIMAL(18,2) NOT NULL CHECK (FundAmount >= 0),
    SupplyDetails TEXT NULL,
    AllocationDate DATE NOT NULL DEFAULT GETDATE()
);
GO

-- AffectedArea: Region-specific crisis impact metrics
CREATE TABLE AffectedArea (
    AffectedAreaID INT IDENTITY(1,1) PRIMARY KEY,
    RegionID INT NOT NULL,
    CrisisID INT NOT NULL,
    TotalAffected INT NOT NULL CHECK (TotalAffected >= 0),
    VulnerableGroups TEXT NULL,
    NeedsAssessment TEXT NULL,
    ImpactLevel AS (TotalAffected / 1000)
);
GO

-- ResponseActivities: Operational response actions taken by organizations
CREATE TABLE ResponseActivities (
    ResponseID INT IDENTITY(1,1) PRIMARY KEY,
    CrisisID INT NOT NULL,
    OrgID INT NOT NULL,
    ActivityDescription TEXT NOT NULL,
    ImplementationDate DATE NOT NULL,
    ResponseUrgency AS (
        CASE 
            WHEN DATEDIFF(DAY, (SELECT StartDate FROM CrisisEvents WHERE CrisisID = ResponseActivities.CrisisID), GETDATE()) <= 7 THEN 'High'
            WHEN DATEDIFF(DAY, (SELECT StartDate FROM CrisisEvents WHERE CrisisID = ResponseActivities.CrisisID), GETDATE()) BETWEEN 8 AND 30 THEN 'Medium'
            ELSE 'Low'
        END
    )
);
GO

-- TemporalData: Tracks status and recovery progress over time
CREATE TABLE TemporalData (
    TemporalID INT IDENTITY(1,1) PRIMARY KEY,
    CrisisID INT NOT NULL,
    DateRecorded DATE NOT NULL DEFAULT GETDATE(),
    StatusUpdate TEXT NOT NULL,
    RecoveryProgress TEXT NULL
);
GO

/*******************************************************************************************
* 2) Add Foreign Keys
*******************************************************************************************/
ALTER TABLE ResourceAllocations 
ADD CONSTRAINT fk_resource_crisis FOREIGN KEY (CrisisID) REFERENCES CrisisEvents(CrisisID) ON DELETE CASCADE ON UPDATE CASCADE;

ALTER TABLE ResourceAllocations 
ADD CONSTRAINT fk_resource_org FOREIGN KEY (OrgID) REFERENCES HumanitarianOrganizations(OrgID) ON DELETE CASCADE ON UPDATE CASCADE;

ALTER TABLE AffectedArea 
ADD CONSTRAINT fk_affected_area_region FOREIGN KEY (RegionID) REFERENCES AffectedRegions(RegionID) ON DELETE CASCADE ON UPDATE CASCADE;

ALTER TABLE AffectedArea 
ADD CONSTRAINT fk_affected_area_crisis FOREIGN KEY (CrisisID) REFERENCES CrisisEvents(CrisisID) ON DELETE CASCADE ON UPDATE CASCADE;

ALTER TABLE ResponseActivities 
ADD CONSTRAINT fk_response_crisis FOREIGN KEY (CrisisID) REFERENCES CrisisEvents(CrisisID) ON DELETE CASCADE ON UPDATE CASCADE;

ALTER TABLE ResponseActivities 
ADD CONSTRAINT fk_response_org FOREIGN KEY (OrgID) REFERENCES HumanitarianOrganizations(OrgID) ON DELETE CASCADE ON UPDATE CASCADE;

ALTER TABLE TemporalData 
ADD CONSTRAINT fk_temporal_crisis FOREIGN KEY (CrisisID) REFERENCES CrisisEvents(CrisisID) ON DELETE CASCADE ON UPDATE CASCADE;
GO