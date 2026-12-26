
/*
===============================================================================
Script Name    : 00_init_database.sql
Project        : Data Warehouse
Database Name  : DataWarehouse
Description    : Initializes the DataWarehouse database and creates the
                 schemas required for the Medallion Architecture.
Architecture   : Bronze -> Silver -> Gold
Platform       : Microsoft SQL Server
===============================================================================
*/

USE master;
GO

-- ============================================================================
-- 1. Create Database
-- ============================================================================

IF DB_ID('DataWarehouse') IS NULL
BEGIN
    CREATE DATABASE DataWarehouse;
    PRINT 'Database DataWarehouse created successfully.';
END
ELSE
BEGIN
    PRINT 'Database DataWarehouse already exists.';
END;
GO

-- ============================================================================
-- 2. Switch to DataWarehouse Database
-- ============================================================================

USE DataWarehouse;
GO

-- ============================================================================
-- 3. Create Medallion Architecture Schemas
-- ============================================================================

-- Bronze Layer: Stores raw data from source systems.
IF SCHEMA_ID('bronze') IS NULL
BEGIN
    EXEC('CREATE SCHEMA bronze');
    PRINT 'Bronze schema created successfully.';
END;
GO

-- Silver Layer: Stores cleaned and transformed data.
IF SCHEMA_ID('silver') IS NULL
BEGIN
    EXEC('CREATE SCHEMA silver');
    PRINT 'Silver schema created successfully.';
END;
GO

-- Gold Layer: Stores business-ready data for analytics and reporting.
IF SCHEMA_ID('gold') IS NULL
BEGIN
    EXEC('CREATE SCHEMA gold');
    PRINT 'Gold schema created successfully.';
END;
GO

-- ============================================================================
-- 4. Verify Database Schemas
-- ============================================================================

SELECT
    SCHEMA_NAME
FROM INFORMATION_SCHEMA.SCHEMATA
WHERE SCHEMA_NAME IN ('bronze', 'silver', 'gold')
ORDER BY SCHEMA_NAME;
GO

/*
===============================================================================
END OF SCRIPT
===============================================================================
*/
