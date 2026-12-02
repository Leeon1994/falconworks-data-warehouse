/*
============================================================
 FalconWorks DW - Database and Schema Setup
============================================================
 Purpose:
     Initialize the FalconWorksDW database and create the
     three schemas required for the Medallion Architecture.

 Note:
     This script is intended for initial database setup.
============================================================
*/

-- Drop and recreate the FalconWorksDW database

USE master;
GO

IF EXISTS (SELECT 1 FROM sys.databases WHERE name = 'FalconWorksDW')
BEGIN
	ALTER DATABASE FalconWorksDW SET SINGLE_USER WITH ROLLBACK IMMEDIATE;

	DROP DATABASE FalconWorksDW;
END;
GO
 
-- Create the data warehouse database
CREATE DATABASE FalconWorksDW;
GO

-- Set the active database context
USE FalconWorksDW;
GO

-- Bronze Layer: Store raw data from source systems
CREATE SCHEMA bronze;
GO

-- Silver Layer: Store cleansed and standardized data
CREATE SCHEMA silver;
GO

-- Gold Layer: Store business-ready data for analytics
CREATE SCHEMA gold;
GO
