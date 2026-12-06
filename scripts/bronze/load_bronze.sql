/*
============================================================
FalconWorks DW - Bronze Data Load
============================================================
Purpose:
	Load raw CRM and ERP data from CSV files into Bronze.

Load Strategy:
	Full load (Truncate and Insert).

Note:
	DatasetRoot is supplied externally through SQLCMD.
============================================================
*/

USE FalconWorksDW;
GO

SET NOCOUNT ON;

PRINT '============================================================';
PRINT 'Loading Bronze Layer';
PRINT '============================================================';

PRINT '------------------------------------------------------------';
PRINT 'Loading CRM Tables';
PRINT '------------------------------------------------------------';

-- CRM: Customer master information

PRINT '>> Truncating: bronze.crm_customers';
TRUNCATE TABLE bronze.crm_customers;

PRINT '>> Inserting: bronze.crm_customers';

BULK INSERT bronze.crm_customers 
FROM '$(DatasetRoot)\source_crm\crm_customers.csv'
WITH
(
	FIRSTROW = 2,
	FIELDTERMINATOR = ',',
	ROWTERMINATOR = '\n',
	TABLOCK,
	KEEPNULLS
);

PRINT CONCAT('>> Inserted:	', @@ROWCOUNT, ' rows');
PRINT '';
GO

-- CRM: Product information

PRINT '>> Truncating: bronze.crm_products';
TRUNCATE TABLE bronze.crm_products;

PRINT '>> Inserting: bronze.crm_products';

BULK INSERT bronze.crm_products
FROM '$(DatasetRoot)\source_crm\crm_products.csv'
WITH
(
	FIRSTROW = 2,
	FIELDTERMINATOR = ',',
	ROWTERMINATOR = '\n',
	TABLOCK,
	KEEPNULLS
);

PRINT CONCAT('>> Inserted:	', @@ROWCOUNT, ' rows');
PRINT '';
GO

-- CRM: Sales order lines

PRINT '>> Truncating: bronze.crm_sales_orders';
TRUNCATE TABLE bronze.crm_sales_orders;

PRINT '>> Inserting: bronze.crm_sales_orders';

BULK INSERT bronze.crm_sales_orders
FROM '$(DatasetRoot)\source_crm\crm_sales_orders.csv'
WITH
(
	FIRSTROW = 2,
	FIELDTERMINATOR = ',',
	ROWTERMINATOR = '\n',
	TABLOCK,
	KEEPNULLS
);

PRINT CONCAT('>> Inserted:	', @@ROWCOUNT, ' rows');
PRINT '';
GO

PRINT '------------------------------------------------------------';
PRINT 'Loading ERP Tables';
PRINT '------------------------------------------------------------';

-- ERP: Customer master information

PRINT '>> Truncating: bronze.erp_customer_master'
TRUNCATE TABLE bronze.erp_customer_master;

PRINT '>> Inserting: bronze.erp_customer_master'

BULK INSERT bronze.erp_customer_master
FROM '$(DatasetRoot)\source_erp\erp_customer_master.csv'
WITH
(
	FIRSTROW = 2,
	FIELDTERMINATOR = ',',
	ROWTERMINATOR = '\n',
	TABLOCK,
	KEEPNULLS
);

PRINT CONCAT('>> Inserted:	', @@ROWCOUNT, ' rows');
PRINT '';
GO

-- ERP: Customer locations

PRINT '>> Truncating: bronze.erp_customer_locations'
TRUNCATE TABLE bronze.erp_customer_locations;

PRINT '>> Inserting: bronze.erp_customer_locations';

BULK INSERT bronze.erp_customer_locations
FROM '$(DatasetRoot)\source_erp\erp_customer_locations.csv'
WITH
(
	FIRSTROW = 2,
	FIELDTERMINATOR = ',',
	ROWTERMINATOR = '\n',
	TABLOCK,
	KEEPNULLS
);

PRINT CONCAT('>> Inserted:	', @@ROWCOUNT, ' rows');
PRINT '';
GO

-- ERP: Product categories

PRINT '>> Truncating: bronze.erp_product_categories'
TRUNCATE TABLE bronze.erp_product_categories

PRINT '>> Inserting: bronze.erp_product_categories'

BULK INSERT bronze.erp_product_categories
FROM '$(DatasetRoot)\source_erp\erp_product_categories.csv'
WITH
(
	FIRSTROW = 2,
	FIELDTERMINATOR = ',',
	ROWTERMINATOR = '\n',
	TABLOCK,
	KEEPNULLS
);

PRINT CONCAT('>> Inserted:	', @@ROWCOUNT, ' rows');
PRINT '';
GO

PRINT '============================================================';
PRINT 'Bronze Layer Load Finished';
PRINT '============================================================';