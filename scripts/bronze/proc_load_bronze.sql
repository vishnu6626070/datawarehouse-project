
/*
===============================================================================
Stored Procedure: Load Bronze Layer
===============================================================================
Project       : DataWarehouse
Layer         : Bronze
Database      : DataWarehouse
Script Name   : proc_load_bronze.sql
Platform      : Microsoft SQL Server

Description:
    This stored procedure loads raw data from external CSV files into
    the Bronze Layer tables.

Loading Strategy:
    1. Truncate existing records from Bronze tables.
    2. Load fresh data using BULK INSERT.
    3. Measure individual table loading durations.
    4. Track total batch execution duration.
    5. Handle and report loading errors.

Source Systems:
    CRM:
        - cust_info.csv
        - prd_info.csv
        - sales_details.csv

    ERP:
        - loc_a101.csv
        - cust_az12.csv
        - px_cat_g1v2.csv

Usage:
    EXEC bronze.load_bronze;

IMPORTANT:
    Update the CSV file paths according to your local environment.
    SQL Server must have permission to access the specified files.

===============================================================================
*/

USE DataWarehouse;
GO

CREATE OR ALTER PROCEDURE bronze.load_bronze
AS
BEGIN
    SET NOCOUNT ON;

    -- Declare execution time variables
    DECLARE
        @start_time       DATETIME2(0),
        @end_time         DATETIME2(0),
        @batch_start_time DATETIME2(0),
        @batch_end_time   DATETIME2(0);

    BEGIN TRY

        SET @batch_start_time = GETDATE();

        PRINT '================================================';
        PRINT '              LOADING BRONZE LAYER               ';
        PRINT '================================================';

        -- ================================================================
        -- 1. Load CRM Source Tables
        -- ================================================================

        PRINT '------------------------------------------------';
        PRINT '               LOADING CRM TABLES                ';
        PRINT '------------------------------------------------';

        -- CRM Customer Information
        SET @start_time = GETDATE();

        PRINT '>> Truncating Table: bronze.crm_cust_info';

        TRUNCATE TABLE bronze.crm_cust_info;

        PRINT '>> Inserting Data Into: bronze.crm_cust_info';

        BULK INSERT bronze.crm_cust_info
        FROM 'D:\Desktop\sql-data-warehouse-project\01_datasets\source_crm\cust_info.csv'
        WITH (
            FIRSTROW = 2,
            FIELDTERMINATOR = ',',
            TABLOCK
        );

        SET @end_time = GETDATE();

        PRINT '>> Load Duration: ' +
            CAST(DATEDIFF(SECOND, @start_time, @end_time) AS NVARCHAR(20))
            + ' seconds';

        PRINT '>> ---------------------------------------------';


        -- CRM Product Information
        SET @start_time = GETDATE();

        PRINT '>> Truncating Table: bronze.crm_prd_info';

        TRUNCATE TABLE bronze.crm_prd_info;

        PRINT '>> Inserting Data Into: bronze.crm_prd_info';

        BULK INSERT bronze.crm_prd_info
        FROM 'D:\Desktop\sql-data-warehouse-project\01_datasets\source_crm\prd_info.csv'
        WITH (
            FIRSTROW = 2,
            FIELDTERMINATOR = ',',
            TABLOCK
        );

        SET @end_time = GETDATE();

        PRINT '>> Load Duration: ' +
            CAST(DATEDIFF(SECOND, @start_time, @end_time) AS NVARCHAR(20))
            + ' seconds';

        PRINT '>> ---------------------------------------------';


        -- CRM Sales Details
        SET @start_time = GETDATE();

        PRINT '>> Truncating Table: bronze.crm_sales_details';

        TRUNCATE TABLE bronze.crm_sales_details;

        PRINT '>> Inserting Data Into: bronze.crm_sales_details';

        BULK INSERT bronze.crm_sales_details
        FROM 'D:\Desktop\sql-data-warehouse-project\01_datasets\source_crm\sales_details.csv'
        WITH (
            FIRSTROW = 2,
            FIELDTERMINATOR = ',',
            TABLOCK
        );

        SET @end_time = GETDATE();

        PRINT '>> Load Duration: ' +
            CAST(DATEDIFF(SECOND, @start_time, @end_time) AS NVARCHAR(20))
            + ' seconds';

        PRINT '>> ---------------------------------------------';


        -- ================================================================
        -- 2. Load ERP Source Tables
        -- ================================================================

        PRINT '------------------------------------------------';
        PRINT '               LOADING ERP TABLES                ';
        PRINT '------------------------------------------------';

        -- ERP Customer Location
        SET @start_time = GETDATE();

        PRINT '>> Truncating Table: bronze.erp_loc_a101';

        TRUNCATE TABLE bronze.erp_loc_a101;

        PRINT '>> Inserting Data Into: bronze.erp_loc_a101';

        BULK INSERT bronze.erp_loc_a101
        FROM 'D:\Desktop\sql-data-warehouse-project\01_datasets\source_erp\loc_a101.csv'
        WITH (
            FIRSTROW = 2,
            FIELDTERMINATOR = ',',
            TABLOCK
        );

        SET @end_time = GETDATE();

        PRINT '>> Load Duration: ' +
            CAST(DATEDIFF(SECOND, @start_time, @end_time) AS NVARCHAR(20))
            + ' seconds';

        PRINT '>> ---------------------------------------------';


        -- ERP Customer Demographics
        SET @start_time = GETDATE();

        PRINT '>> Truncating Table: bronze.erp_cust_az12';

        TRUNCATE TABLE bronze.erp_cust_az12;

        PRINT '>> Inserting Data Into: bronze.erp_cust_az12';

        BULK INSERT bronze.erp_cust_az12
        FROM 'D:\Desktop\sql-data-warehouse-project\01_datasets\source_erp\cust_az12.csv'
        WITH (
            FIRSTROW = 2,
            FIELDTERMINATOR = ',',
            TABLOCK
        );

        SET @end_time = GETDATE();

        PRINT '>> Load Duration: ' +
            CAST(DATEDIFF(SECOND, @start_time, @end_time) AS NVARCHAR(20))
            + ' seconds';

        PRINT '>> ---------------------------------------------';


        -- ERP Product Categories
        SET @start_time = GETDATE();

        PRINT '>> Truncating Table: bronze.erp_px_cat_g1v2';

        TRUNCATE TABLE bronze.erp_px_cat_g1v2;

        PRINT '>> Inserting Data Into: bronze.erp_px_cat_g1v2';

        BULK INSERT bronze.erp_px_cat_g1v2
        FROM 'D:\Desktop\sql-data-warehouse-project\01_datasets\source_erp\px_cat_g1v2.csv'
        WITH (
            FIRSTROW = 2,
            FIELDTERMINATOR = ',',
            TABLOCK
        );

        SET @end_time = GETDATE();

        PRINT '>> Load Duration: ' +
            CAST(DATEDIFF(SECOND, @start_time, @end_time) AS NVARCHAR(20))
            + ' seconds';

        PRINT '>> ---------------------------------------------';


        -- ================================================================
        -- 3. Batch Execution Summary
        -- ================================================================

        SET @batch_end_time = GETDATE();

        PRINT '================================================';
        PRINT '          BRONZE LAYER LOADING COMPLETED         ';
        PRINT '================================================';

        PRINT 'Total Load Duration: ' +
            CAST(
                DATEDIFF(SECOND, @batch_start_time, @batch_end_time)
                AS NVARCHAR(20)
            ) + ' seconds';

        PRINT '================================================';

    END TRY

    BEGIN CATCH

        -- ================================================================
        -- 4. Error Handling
        -- ================================================================

        PRINT '================================================';
        PRINT '       ERROR OCCURRED DURING BRONZE LOADING      ';
        PRINT '================================================';

        PRINT 'Error Message: ' + ERROR_MESSAGE();

        PRINT 'Error Number: ' +
            CAST(ERROR_NUMBER() AS NVARCHAR(20));

        PRINT 'Error State: ' +
            CAST(ERROR_STATE() AS NVARCHAR(20));

        PRINT 'Error Line: ' +
            CAST(ERROR_LINE() AS NVARCHAR(20));

        PRINT '================================================';

        THROW;

    END CATCH;

END;
GO


-- ============================================================================
-- 5. Execute Bronze Loading Procedure
-- ============================================================================

EXEC bronze.load_bronze;
GO

/*
===============================================================================
END OF SCRIPT
===============================================================================
*/
