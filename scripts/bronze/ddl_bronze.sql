/*
============================================================
 FalconWorks DW - Bronze Table Definitions
============================================================
 Purpose:
     Create tables for raw CRM and ERP source data.

 Warning:
     Existing Bronze tables and their data are deleted
     and recreated when this script is executed.
============================================================
*/

USE FalconWorksDW;
GO

-- CRM: Customer Master Information
IF OBJECT_ID('bronze.crm_customers', 'U') IS NOT NULL
BEGIN
	DROP TABLE bronze.crm_customers;
END;
GO

CREATE TABLE bronze.crm_customers 
(
	customer_id INT NULL,
	customer_code NVARCHAR(50) NULL,
	company_name NVARCHAR(150) NULL,
	industry NVARCHAR(100) NULL,
	customer_group NVARCHAR(50) NULL,
	account_status NVARCHAR(20) NULL,
	created_date DATE NULL
);
GO

-- CRM: Product details and effective dates
IF OBJECT_ID('bronze.crm_products','U') IS NOT NULL
BEGIN
	DROP TABLE bronze.crm_products;
END;
GO

CREATE TABLE bronze.crm_products 
(
	product_id INT NULL,
	product_code NVARCHAR(50) NULL,
	product_name NVARCHAR(150) NULL,
	product_cost DECIMAL(18,2) NULL,
	product_line NVARCHAR(20) NULL,
	start_date DATE NULL,
	end_date DATE NULL
);
GO

-- CRM: Sale order lines
IF OBJECT_ID('bronze.crm_sales_orders','U') IS NOT NULL
BEGIN
	DROP TABLE bronze.crm_sales_orders;
END;
GO

CREATE TABLE bronze.crm_sales_orders (
	order_number NVARCHAR(50) NULL,
	line_number INT NULL,
	product_code NVARCHAR(50) NULL,
	customer_id INT NULL,
	order_date INT NULL,
	shipping_date INT NULL,
	due_date INT NULL,
	sales_amount DECIMAL(18,2) NULL,
	quantity INT NULL,
	unit_price DECIMAL(18,2) NULL
);
GO

-- ERP: Additional customer master information
IF OBJECT_ID('bronze.erp_customer_master','U') IS NOT NULL
BEGIN
	DROP TABLE bronze.erp_customer_master;
END;
GO

CREATE TABLE bronze.erp_customer_master (
	customer_code NVARCHAR(50) NULL,
	established_date DATE NULL,
	account_status NVARCHAR(20) NULL,
	credit_terms_days int NULL
);
GO

-- ERP: Customer country and city
IF OBJECT_ID('bronze.erp_customer_locations','U') IS NOT NULL
BEGIN
	DROP TABLE bronze.erp_customer_locations;
END;
GO

CREATE TABLE bronze.erp_customer_locations 
(
	customer_code NVARCHAR(50) NULL,
	country NVARCHAR(50) NULL,
	city NVARCHAR(50) NULL
);
GO

-- ERP: Product category and maintenance information

IF OBJECT_ID('bronze.erp_product_categories','U') IS NOT NULL 
BEGIN
	DROP TABLE bronze.erp_product_categories;
END;
GO

CREATE TABLE bronze.erp_product_categories 
(
	category_code NVARCHAR(50) NULL,
	category_name NVARCHAR(100) NULL,
	subcategory_name NVARCHAR(100) NULL,
	maintenance_required NVARCHAR(20) NULL
);
GO