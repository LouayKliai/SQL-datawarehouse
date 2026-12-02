-- Switch to the master database
USE master;
GO

-- Drop and recreate the 'sqlDataWarehouse' database
IF EXISTS (SELECT 1 FROM sys.databases WHERE name = 'sqlDataWarehouse')
BEGIN
    -- Disconnect active users
    ALTER DATABASE sqlDataWarehouse SET SINGLE_USER WITH ROLLBACK IMMEDIATE;

    -- Delete the existing database
    DROP DATABASE sqlDataWarehouse;
END;
GO

-- Create the 'sqlDataWarehouse' database
CREATE DATABASE sqlDataWarehouse;
GO

-- Switch to the 'sqlDataWarehouse' database
USE sqlDataWarehouse;
GO

-- Create the Bronze, Silver, and Gold schemas
CREATE SCHEMA bronze;
GO

CREATE SCHEMA silver;
GO

CREATE SCHEMA gold;
GO

-- GO: Separates SQL batches.
-- It tells SQL Server to execute the statements
-- written before GO before moving to the next batch.
