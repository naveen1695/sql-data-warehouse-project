/*
===============================================================================
Stored Procedure: Load Bronze Layer (Source -> Bronze)
===============================================================================
Script Purpose:
    This stored procedure loads data into the 'bronze' schema from external CSV files. 
    It performs the following actions:
    - Truncates the bronze tables before loading data.
    - Uses the `BULK INSERT` command to load data from csv Files to bronze tables.

Parameters:
    None. 
   This stored procedure does not accept any parameters or return any values.

Usage Example:
    EXEC bronze.load_bronze;
===============================================================================
*/

create or alter procedure bronze.load_bronze as
begin
 DECLARE @start_time DATETIME, @end_time DATETIME,@batch_start_time DATETIME, @batch_end_time DATETIME;
 BEGIN TRY
        print '==================================================';
        print 'loading bronze layer';
        print '==================================================';

        print '--------------------------------------------------';
        print 'Loading CRM Tables';
        print '--------------------------------------------------';
        SET @start_time = GETDATE();
        print '>> Truncating Table: bronze.crm_cust_info';
        truncate table bronze.crm_cust_info

        print '>> Inserting data into: bronze.crm_cust_info';
        bulk insert bronze.crm_cust_info
        from 'C:\Users\knave\Downloads\sql_data\sql-data-warehouse-project\datasets\source_crm\cust_info.csv'
        with (
              firstrow = 2,
              fieldterminator = ',',
              tablock
        );
        SET @end_time = GETDATE();
        Print '>> Load Duration: ' + cast(DATEDIFF(second, @start_time, @end_time) as nvarchar) + 'seconds';
        Print '>> ----------------------';

        SET @start_time = GETDATE()
        print '>> Truncating Table: bronze.crm_prd_info';
        truncate table bronze.crm_prd_info

        print '>> Inserting data into: bronze.crm_prd_info';
        bulk insert bronze.crm_prd_info
        from 'C:\Users\knave\Downloads\sql_data\sql-data-warehouse-project\datasets\source_crm\prd_info.csv'
        with (
              firstrow = 2,
              fieldterminator = ',',
              tablock
        );
        SET @end_time = GETDATE();
        Print '>> Load Duration: ' + cast(DATEDIFF(second, @start_time, @end_time) as nvarchar) + 'seconds';
        Print '>> ----------------------';

        SET @start_time = GETDATE();
        print '>> Truncating Table: bronze.crm_sales_details';
        truncate table bronze.crm_sales_details

        print '>> Inserting data into: bronze.crm_sales_details';
        bulk insert bronze.crm_sales_details
        from 'C:\Users\knave\Downloads\sql_data\sql-data-warehouse-project\datasets\source_crm\sales_details.csv'
        with (
              firstrow = 2,
              fieldterminator = ',',
              tablock
        );
        SET @end_time = GETDATE();
        Print '>> Load Duration: ' + cast(DATEDIFF(second, @start_time, @end_time) as nvarchar) + 'seconds';
        Print '>> ----------------------';



        print '--------------------------------------------------';
        print 'Loading ERP Tables';
        print '--------------------------------------------------';

        SET @start_time = GETDATE();
        print '>> Truncating Table: bronze.erp_cust_az12';
        truncate table bronze.erp_cust_az12

        print '>> Inserting data into: bronze.erp_cust_az12';
        bulk insert bronze.erp_cust_az12
        from 'C:\Users\knave\Downloads\sql_data\sql-data-warehouse-project\datasets\source_erp\cust_az12.csv'
        with (
              firstrow = 2,
              fieldterminator = ',',
              tablock
        );
        SET @end_time = GETDATE();
        Print '>> Load Duration: ' + cast(DATEDIFF(second, @start_time, @end_time) as nvarchar) + 'seconds';
        Print '>> ----------------------';

        SET @start_time = GETDATE();
        print '>> Truncating Table: bronze.erp_loc_a101';
        truncate table bronze.erp_loc_a101

        print '>> Inserting data into: bronze.erp_loc_a101';
        bulk insert bronze.erp_loc_a101
        from 'C:\Users\knave\Downloads\sql_data\sql-data-warehouse-project\datasets\source_erp\loc_a101.csv'
        with (
              firstrow = 2,
              fieldterminator = ',',
              tablock
        );
        SET @end_time = GETDATE();
        Print '>> Load Duration: ' + cast(DATEDIFF(second, @start_time, @end_time) as nvarchar) + 'seconds';
        Print '>> ----------------------';

        SET @start_time = GETDATE();
        print '>> Truncating Table: bronze.erp_px_cat_g1v2';
        truncate table bronze.erp_px_cat_g1v2

        print '>> Inserting data into: bronze.erp_px_cat_g1v2';
        bulk insert bronze.erp_px_cat_g1v2
        from 'C:\Users\knave\Downloads\sql_data\sql-data-warehouse-project\datasets\source_erp\px_cat_g1v2.csv'
        with (
              firstrow = 2,
              fieldterminator = ',',
              tablock
        );
        SET @end_time = GETDATE();
        Print '>> Load Duration: ' + cast(DATEDIFF(second, @start_time, @end_time) as nvarchar) + 'seconds';
        Print '>> ----------------------';

        SET @batch_end_time = GETDATE() ;
        print '=================================================';
        Print ' Loading Bronze Layer is completed';
        Print '>>> Total Load Duration: ' + CAST(DATEDIFF(SECOND, @batch_start_time, @batch_end_time) AS NVARCHAR) + 'seconds';
        print '=================================================';

  END TRY
  BEGIN CATCH
        Print '================================================='
        print 'ERROR OCCURED DURING LOADING BRONZE LAYER'
        print 'ERROR Message' + ERROR_MESSAGE();
        print 'ERROR Message' + CAST(ERROR_NUMBER() AS NVARCHAR);
        print 'ERROR Message' + CAST(ERROR_STATE() AS NVARCHAR);
        Print '================================================='
  END CATCH

end
