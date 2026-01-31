use master
GO
IF EXISTS (SELECT name FROM sys.databases WHERE name = 'cs5305_ec1')
BEGIN
    ALTER DATABASE cs5305_ec1 SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE cs5305_ec1;
END
GO

CREATE DATABASE cs5305_ec1;
GO

USE cs5305_ec1;
GO

ALTER DATABASE cs5305_ec1 ADD FILEGROUP FG_V1_T1;
ALTER DATABASE cs5305_ec1 ADD FILEGROUP FG_V1_T2;
ALTER DATABASE cs5305_ec1 ADD FILEGROUP FG_V2;
ALTER DATABASE cs5305_ec1 ADD FILEGROUP FG_V3;
ALTER DATABASE cs5305_ec1 ADD FILEGROUP FG_V4;
GO

ALTER DATABASE cs5305_ec1 ADD FILE(
    NAME = 'FG_V1_T1_file1',
    FILENAME = '/var/opt/mssql/v1/FG_V1_T1_file1.ndf',
    SIZE = 5MB,
    FILEGROWTH = 5MB
),
(
    NAME = 'FG_V1_T1_file2',
    FILENAME = '/var/opt/mssql/v1/FG_V1_T1_file2.ndf',
    SIZE = 5MB,
    FILEGROWTH = 5MB
)TO FILEGROUP FG_V1_T1;
GO

ALTER DATABASE cs5305_ec1 ADD FILE(
    NAME = 'FG_V1_T2_file1',
    FILENAME = '/var/opt/mssql/v1/FG_V1_T2_file1.ndf',
    SIZE = 5MB,
    FILEGROWTH = 5MB
)TO FILEGROUP FG_V1_T2;
GO

ALTER DATABASE cs5305_ec1 ADD FILE(
    NAME = 'FG_V2_file1',
    FILENAME = '/var/opt/mssql/v2/FG_V2_file1.ndf',
    SIZE = 5MB,
    FILEGROWTH = 5MB
),(
    NAME = 'FG_V2_file2',
    FILENAME = '/var/opt/mssql/v2/FG_V2_file2.ndf',
    SIZE = 5MB,
    FILEGROWTH = 5MB
),(
    NAME = 'FG_V2_file3',
    FILENAME = '/var/opt/mssql/v2/FG_V2_file3.ndf',
    SIZE = 5MB,
    FILEGROWTH = 5MB
)TO FILEGROUP FG_V2;
GO

ALTER DATABASE cs5305_ec1 ADD FILE(
    NAME = 'FG_V3_file1',
    FILENAME = '/var/opt/mssql/v3/FG_V3_file1.ndf',
    SIZE = 5MB,
    FILEGROWTH = 5MB
),(
    NAME = 'FG_V3_file2',
    FILENAME = '/var/opt/mssql/v3/FG_V3_file2.ndf',
    SIZE = 5MB,
    FILEGROWTH = 5MB
)TO FILEGROUP FG_V3;
GO

ALTER DATABASE cs5305_ec1 ADD FILE(
    NAME = 'FG_V4_file1',
    FILENAME = '/var/opt/mssql/v4/FG_V4_file1.ndf',
    SIZE = 5MB,
    FILEGROWTH = 5MB
),(
    NAME = 'FG_V4_file2',
    FILENAME = '/var/opt/mssql/v4/FG_V4_file2.ndf',
    SIZE = 5MB,
    FILEGROWTH = 5MB
),(
    NAME = 'FG_V4_file3',
    FILENAME = '/var/opt/mssql/v4/FG_V4_file3.ndf',
    SIZE = 5MB,
    FILEGROWTH = 5MB
),(
    NAME = 'FG_V4_file4',
    FILENAME = '/var/opt/mssql/v4/FG_V4_file4.ndf',
    SIZE = 5MB,
    FILEGROWTH = 5MB
)TO FILEGROUP FG_V4;
GO

CREATE PARTITION FUNCTION pf_FlightsDate (DATE)
AS RANGE RIGHT FOR VALUES ('2026-02-02');
GO

CREATE PARTITION FUNCTION pf_BookingsDate (DATE)
AS RANGE RIGHT FOR VALUES ('2026-02-01', '2026-02-02');
GO

CREATE PARTITION SCHEME ps_FlightsDate
AS PARTITION pf_FlightsDate
TO (FG_V1_T1, FG_V2);
GO

CREATE PARTITION SCHEME ps_BookingsDate
AS PARTITION pf_BookingsDate
TO (FG_V1_T2, FG_V3, FG_V4);
GO

CREATE TABLE Flights(
    FlightID INT IDENTITY (1,1) NOT NULL,
    FlightDate DATE NOT NULL,
    FlightNumber VARCHAR (10) NOT NULL,
    Origin CHAR (3) NOT NULL,
    Destination CHAR (3) NOT NULL,

    CONSTRAINT PK_Flights PRIMARY KEY CLUSTERED (FlightDate,FlightID)
) ON ps_FlightsDate(FlightDate);
GO

CREATE TABLE Bookings(
    BookingID INT IDENTITY (1,1) NOT NULL,
    BookingDate DATE NOT NULL,
    BookingName NVARCHAR(100) NOT NULL,
    PricePaid DECIMAL(10,2) NOT NULL,

    CONSTRAINT PK_Bookings PRIMARY KEY CLUSTERED (BookingDate, BookingID)
) ON ps_BookingsDate(BookingDate);
GO



