/*
===========================================
STORED PROCEDURE : Load Bronze Layer (Source -> Bronze)
===========================================
*/
USE DataWarehouse;
GO

CREATE OR ALTER PROCEDURE bronze.load_bronze
AS
BEGIN

    -- Variables for tracking time
    DECLARE @start_time DATETIME,
            @end_time DATETIME,
            @batch_start_time DATETIME,
            @batch_end_time DATETIME;

    BEGIN TRY

        -- =============================================
        -- START OF BATCH
        -- =============================================

        SET @batch_start_time = GETDATE();

        PRINT '============================================';
        PRINT 'LOADING THE BRONZE LAYER';
        PRINT '============================================';

        PRINT 'Batch Start Time: ' + CAST(@batch_start_time AS NVARCHAR(30));

        -- =============================================
        -- LOADING CRM DATASET
        -- =============================================

        PRINT '--------------------------------------------';
        PRINT 'LOADING THE CRM DATASET';
        PRINT '--------------------------------------------';


        -- 1. CRM CUSTOMER INFORMATION

        SET @start_time = GETDATE();

        PRINT '>> TRUNCATING TABLE: bronze.crm_cust_info';

        TRUNCATE TABLE bronze.crm_cust_info;

        PRINT '>> INSERTING TABLE: bronze.crm_cust_info';

        BULK INSERT bronze.crm_cust_info
        FROM 'C:\Users\dell\OneDrive\Documents\Data Warehouse Project\Datasets\sql-data-warehouse-project-main\01_datasets\source_crm\cust_info.csv'
        WITH (
            FIRSTROW = 2,
            FIELDTERMINATOR = ',',
            TABLOCK
        );

        SET @end_time = GETDATE();

        PRINT '>> Load Duration: ' +
        CAST(DATEDIFF(SECOND, @start_time, @end_time) AS NVARCHAR(20))
        + ' Seconds.';

        PRINT '--------------------------------------------';


        -- 2. CRM PRODUCT INFORMATION

        SET @start_time = GETDATE();

        PRINT '>> TRUNCATING TABLE: bronze.crm_prd_info';

        TRUNCATE TABLE bronze.crm_prd_info;

        PRINT '>> INSERTING TABLE: bronze.crm_prd_info';

        BULK INSERT bronze.crm_prd_info
        FROM 'C:\Users\dell\OneDrive\Documents\Data Warehouse Project\Datasets\sql-data-warehouse-project-main\01_datasets\source_crm\prd_info.csv'
        WITH (
            FIRSTROW = 2,
            FIELDTERMINATOR = ',',
            TABLOCK
        );

        SET @end_time = GETDATE();

        PRINT '>> Load Duration: ' +
        CAST(DATEDIFF(SECOND, @start_time, @end_time) AS NVARCHAR(20))
        + ' Seconds.';

        PRINT '--------------------------------------------';


        -- 3. CRM SALES DETAILS

        SET @start_time = GETDATE();

        PRINT '>> TRUNCATING TABLE: bronze.crm_sales_details';

        TRUNCATE TABLE bronze.crm_sales_details;

        PRINT '>> INSERTING TABLE: bronze.crm_sales_details';

        BULK INSERT bronze.crm_sales_details
        FROM 'C:\Users\dell\OneDrive\Documents\Data Warehouse Project\Datasets\sql-data-warehouse-project-main\01_datasets\source_crm\sales_details.csv'
        WITH (
            FIRSTROW = 2,
            FIELDTERMINATOR = ',',
            TABLOCK
        );

        SET @end_time = GETDATE();

        PRINT '>> Load Duration: ' +
        CAST(DATEDIFF(SECOND, @start_time, @end_time) AS NVARCHAR(20))
        + ' Seconds.';

        PRINT '--------------------------------------------';


        -- =============================================
        -- LOADING ERP DATASET
        -- =============================================

        PRINT '--------------------------------------------';
        PRINT 'LOADING THE ERP DATASET';
        PRINT '--------------------------------------------';


        -- 4. ERP CUSTOMER INFORMATION

        SET @start_time = GETDATE();

        PRINT '>> TRUNCATING TABLE: bronze.erp_cust_az12';

        TRUNCATE TABLE bronze.erp_cust_az12;

        PRINT '>> INSERTING TABLE: bronze.erp_cust_az12';

        BULK INSERT bronze.erp_cust_az12
        FROM 'C:\Users\dell\OneDrive\Documents\Data Warehouse Project\Datasets\sql-data-warehouse-project-main\01_datasets\source_erp\CUST_AZ12.csv'
        WITH (
            FIRSTROW = 2,
            FIELDTERMINATOR = ',',
            TABLOCK
        );

        SET @end_time = GETDATE();

        PRINT '>> Load Duration: ' +
        CAST(DATEDIFF(SECOND, @start_time, @end_time) AS NVARCHAR(20))
        + ' Seconds.';

        PRINT '--------------------------------------------';


        -- 5. ERP LOCATION INFORMATION

        SET @start_time = GETDATE();

        PRINT '>> TRUNCATING TABLE: bronze.erp_loc_a101';

        TRUNCATE TABLE bronze.erp_loc_a101;

        PRINT '>> INSERTING TABLE: bronze.erp_loc_a101';

        BULK INSERT bronze.erp_loc_a101
        FROM 'C:\Users\dell\OneDrive\Documents\Data Warehouse Project\Datasets\sql-data-warehouse-project-main\01_datasets\source_erp\LOC_A101.csv'
        WITH (
            FIRSTROW = 2,
            FIELDTERMINATOR = ',',
            TABLOCK
        );

        SET @end_time = GETDATE();

        PRINT '>> Load Duration: ' +
        CAST(DATEDIFF(SECOND, @start_time, @end_time) AS NVARCHAR(20))
        + ' Seconds.';

        PRINT '--------------------------------------------';


        -- 6. ERP PRODUCT CATEGORY INFORMATION

        SET @start_time = GETDATE();

        PRINT '>> TRUNCATING TABLE: bronze.erp_px_cat_g1v2';

        TRUNCATE TABLE bronze.erp_px_cat_g1v2;

        PRINT '>> INSERTING TABLE: bronze.erp_px_cat_g1v2';

        BULK INSERT bronze.erp_px_cat_g1v2
        FROM 'C:\Users\dell\OneDrive\Documents\Data Warehouse Project\Datasets\sql-data-warehouse-project-main\01_datasets\source_erp\PX_CAT_G1V2.csv'
        WITH (
            FIRSTROW = 2,
            FIELDTERMINATOR = ',',
            TABLOCK
        );

        SET @end_time = GETDATE();

        PRINT '>> Load Duration: ' +
        CAST(DATEDIFF(SECOND, @start_time, @end_time) AS NVARCHAR(20))
        + ' Seconds.';

        PRINT '--------------------------------------------';


        -- =============================================
        -- VERIFY TOTAL ROWS IN ALL TABLES
        -- =============================================

        PRINT '============================================';
        PRINT 'VERIFYING BRONZE TABLES';
        PRINT '============================================';

        SELECT 'crm_cust_info' AS Table_Name, COUNT(*) AS Total_Rows
        FROM bronze.crm_cust_info

        UNION ALL

        SELECT 'crm_prd_info', COUNT(*)
        FROM bronze.crm_prd_info

        UNION ALL

        SELECT 'crm_sales_details', COUNT(*)
        FROM bronze.crm_sales_details

        UNION ALL

        SELECT 'erp_cust_az12', COUNT(*)
        FROM bronze.erp_cust_az12

        UNION ALL

        SELECT 'erp_loc_a101', COUNT(*)
        FROM bronze.erp_loc_a101

        UNION ALL

        SELECT 'erp_px_cat_g1v2', COUNT(*)
        FROM bronze.erp_px_cat_g1v2;


        -- =============================================
        -- END OF BATCH
        -- =============================================

        SET @batch_end_time = GETDATE();

        PRINT '============================================';
        PRINT 'BRONZE LAYER LOADING COMPLETED';
        PRINT '============================================';

        PRINT 'Batch Start Time: ' +
        CAST(@batch_start_time AS NVARCHAR(30));

        PRINT 'Batch End Time: ' +
        CAST(@batch_end_time AS NVARCHAR(30));

        PRINT 'Total Batch Duration: ' +
        CAST(DATEDIFF(SECOND, @batch_start_time, @batch_end_time) AS NVARCHAR(20))
        + ' Seconds.';

        PRINT '============================================';

    END TRY

    BEGIN CATCH

        PRINT '============================================';
        PRINT 'ERROR OCCURRED DURING BRONZE LAYER LOADING';
        PRINT '============================================';

        PRINT 'Error Message: ' + ERROR_MESSAGE();

        PRINT 'Error Number: ' +
        CAST(ERROR_NUMBER() AS NVARCHAR(20));

        PRINT 'Error State: ' +
        CAST(ERROR_STATE() AS NVARCHAR(20));

        PRINT 'Error Line: ' +
        CAST(ERROR_LINE() AS NVARCHAR(20));

        PRINT '============================================';

        THROW;

    END CATCH

END;
GO


-- =============================================
-- EXECUTE BRONZE STORED PROCEDURE
-- =============================================

EXEC bronze.load_bronze;
GO
