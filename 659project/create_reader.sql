USE master;
CREATE LOGIN reader WITH PASSWORD = '659visitor!SU';

USE main;
CREATE USER reader FOR LOGIN reader;
GRANT SELECT ON SCHEMA::dbo TO reader;