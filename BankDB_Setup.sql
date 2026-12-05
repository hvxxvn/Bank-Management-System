IF DB_ID('BankDB') IS NULL CREATE DATABASE BankDB;
GO
USE BankDB;
GO

IF OBJECT_ID('dbo.TransferLogs')   IS NOT NULL DROP TABLE dbo.TransferLogs;
IF OBJECT_ID('dbo.LoginRegisters') IS NOT NULL DROP TABLE dbo.LoginRegisters;
IF OBJECT_ID('dbo.Clients')        IS NOT NULL DROP TABLE dbo.Clients;
IF OBJECT_ID('dbo.Users')          IS NOT NULL DROP TABLE dbo.Users;
GO

CREATE TABLE dbo.Users (
    UserID     INT IDENTITY(1,1) PRIMARY KEY,
    FirstName  NVARCHAR(50)  NOT NULL,
    LastName   NVARCHAR(50)  NOT NULL,
    Email      NVARCHAR(100) NOT NULL,
    Phone      NVARCHAR(30)  NOT NULL,
    Username   NVARCHAR(50)  NOT NULL UNIQUE,
    [Password] NVARCHAR(100) NOT NULL,
    Permission INT           NOT NULL
);

CREATE TABLE dbo.Clients (
    ClientID  INT IDENTITY(1,1) PRIMARY KEY,
    AccNumber NVARCHAR(50)  NOT NULL UNIQUE,
    FirstName NVARCHAR(50)  NOT NULL,
    LastName  NVARCHAR(50)  NOT NULL,
    Email     NVARCHAR(100) NOT NULL,
    Phone     NVARCHAR(30)  NOT NULL,
    PinCode   NVARCHAR(20)  NOT NULL,
    Balance   DECIMAL(18,2) NOT NULL DEFAULT 0
);

CREATE TABLE dbo.LoginRegisters (
    LoginID INT IDENTITY(1,1) PRIMARY KEY,
    [Date]  DATETIME NOT NULL,
    UserID  INT NULL,
    CONSTRAINT FK_LoginRegisters_Users FOREIGN KEY (UserID)
        REFERENCES dbo.Users(UserID) ON DELETE CASCADE
);

CREATE TABLE dbo.TransferLogs (
    TransferID  INT IDENTITY(1,1) PRIMARY KEY,
    [Date]      DATETIME NOT NULL,
    FromAccount NVARCHAR(50) NOT NULL,
    ToAccount   NVARCHAR(50) NOT NULL,
    Amount      DECIMAL(18,2) NOT NULL,
    PerformedBy NVARCHAR(50) NOT NULL
);
GO

-- Default admin (Permission -1 = all permissions)
INSERT INTO dbo.Users (FirstName, LastName, Email, Phone, Username, [Password], Permission)
VALUES ('Admin', 'Admin', 'admin@bank.com', '0000000000', 'admin', 'admin123', -1);

-- Two sample clients to test deposit / transfer
INSERT INTO dbo.Clients (AccNumber, FirstName, LastName, Email, Phone, PinCode, Balance)
VALUES ('A101', 'Ali',  'Khan',   'ali@mail.com',  '03001234567', '1234', 5000),
       ('A102', 'Sara', 'Ahmed',  'sara@mail.com', '03007654321', '4321', 3000);
GO

SELECT 'Users' AS TableName, COUNT(*) AS Total FROM dbo.Users
UNION ALL SELECT 'Clients', COUNT(*) FROM dbo.Clients;
