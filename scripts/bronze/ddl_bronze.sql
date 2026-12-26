
/*
===============================================================================
DDL Script: Create Bronze Layer Tables
===============================================================================
Project       : DataWarehouse
Layer         : Bronze
Database      : DataWarehouse
Description   : Creates six Bronze Layer tables to store raw data from
                CRM and ERP source systems.

Tables:
    CRM:
        1. crm_cust_info
        2. crm_prd_info
        3. crm_sales_details

    ERP:
        4. erp_loc_a101
        5. erp_cust_az12
        6. erp_px_cat_g1v2

WARNING:
    Existing tables are dropped before recreation.
    This operation permanently deletes existing table data.

===============================================================================
*/

USE DataWarehouse;
GO

-- ============================================================================
-- 1. CRM: Customer Information
-- ============================================================================

IF OBJECT_ID('bronze.crm_cust_info', 'U') IS NOT NULL
    DROP TABLE bronze.crm_cust_info;
GO

CREATE TABLE bronze.crm_cust_info
(
    cst_id              INT,
    cst_key             NVARCHAR(50),
    cst_firstname       NVARCHAR(50),
    cst_lastname        NVARCHAR(50),
    cst_marital_status  NVARCHAR(50),
    cst_gndr            NVARCHAR(50),
    cst_create_date     DATE
);
GO

-- ============================================================================
-- 2. CRM: Product Information
-- ============================================================================

IF OBJECT_ID('bronze.crm_prd_info', 'U') IS NOT NULL
    DROP TABLE bronze.crm_prd_info;
GO

CREATE TABLE bronze.crm_prd_info
(
    prd_id          INT,
    prd_key         NVARCHAR(50),
    prd_nm          NVARCHAR(50),
    prd_cost        INT,
    prd_line        NVARCHAR(50),
    prd_start_dt    DATETIME,
    prd_end_dt      DATETIME
);
GO

-- ============================================================================
-- 3. CRM: Sales Details
-- ============================================================================

IF OBJECT_ID('bronze.crm_sales_details', 'U') IS NOT NULL
    DROP TABLE bronze.crm_sales_details;
GO

CREATE TABLE bronze.crm_sales_details
(
    sls_ord_num     NVARCHAR(50),
    sls_prd_key     NVARCHAR(50),
    sls_cust_id     INT,
    sls_order_dt    INT,
    sls_ship_dt     INT,
    sls_due_dt      INT,
    sls_sales       INT,
    sls_quantity    INT,
    sls_price       INT
);
GO

-- ============================================================================
-- 4. ERP: Customer Location
-- ============================================================================

IF OBJECT_ID('bronze.erp_loc_a101', 'U') IS NOT NULL
    DROP TABLE bronze.erp_loc_a101;
GO

CREATE TABLE bronze.erp_loc_a101
(
    cid     NVARCHAR(50),
    cntry   NVARCHAR(50)
);
GO

-- ============================================================================
-- 5. ERP: Customer Demographics
-- ============================================================================

IF OBJECT_ID('bronze.erp_cust_az12', 'U') IS NOT NULL
    DROP TABLE bronze.erp_cust_az12;
GO

CREATE TABLE bronze.erp_cust_az12
(
    cid     NVARCHAR(50),
    bdate   DATE,
    gen     NVARCHAR(50)
);
GO

-- ============================================================================
-- 6. ERP: Product Categories
-- ============================================================================

IF OBJECT_ID('bronze.erp_px_cat_g1v2', 'U') IS NOT NULL
    DROP TABLE bronze.erp_px_cat_g1v2;
GO

CREATE TABLE bronze.erp_px_cat_g1v2
(
    id              NVARCHAR(50),
    cat             NVARCHAR(50),
    subcat          NVARCHAR(50),
    maintenance     NVARCHAR(50)
);
GO

-- ============================================================================
-- 7. Verify Bronze Layer Tables
-- ============================================================================

SELECT
    TABLE_SCHEMA,
    TABLE_NAME
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_SCHEMA = 'bronze'
    AND TABLE_TYPE = 'BASE TABLE'
ORDER BY TABLE_NAME;
GO

/*
===============================================================================
END OF SCRIPT
===============================================================================
*/
