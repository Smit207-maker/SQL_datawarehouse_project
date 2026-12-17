/*
====================================================================
Create Database and Schemas
====================================================================

Script Purpose:
    This script creates a new database named 'Warehouse' after checking if it already exists.
    If the database exists, it is dropped and recreated. Additionally, the script sets up three schemas
    within the database: 'bronze', 'silver', and 'gold'.

WARNING:
    Running this script will drop the entire 'DataWarehouse' database if it exists.
    All data in the database will be permanently deleted. Proceed with caution
    and ensure you have proper backups before running this script.
*/
use Master;
GO

  
-- Drop and recreate the 'Warehouse' database
IF EXISTS (SELECT 1 FROM sys.databases WHERE name = 'Warehouse')
BEGIN
    ALTER DATABASE Warehouse SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE Warehouse;
END;
GO
--Create and Use database 'Warehouse'
Create Database Warehouse;
USE Warehouse;

--Create Schemas
CREATE SCHEMA bronze;
GO
CREATE SCHEMA silver;
GO
CREATE SCHEMA gold;
GO
