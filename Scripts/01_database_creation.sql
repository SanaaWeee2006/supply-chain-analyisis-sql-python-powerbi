-- ============================================================
-- CREATE DATABASE
-- ============================================================

USE master;
GO

-- Drop if exists , then create database
IF DB_ID('SupplyChainDB') IS NULL
    CREATE DATABASE SupplyChainDB;
GO

-- Switch into it
USE SupplyChainDB;
GO
