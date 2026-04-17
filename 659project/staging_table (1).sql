-- DDL staging table to load the csv. 

DROP TABLE staging_athletes;

CREATE TABLE staging_athletes (
    athlete_name NVARCHAR(100),
    athlete_gender CHAR(1),
    athlete_year NVARCHAR(20),
    university_name NVARCHAR(100),
    university_abbreviation NVARCHAR(20),
    university_conference NVARCHAR(100),
    university_url NVARCHAR(200),
    university_division NVARCHAR(20),
    university_location NVARCHAR(200),
    sport_name NVARCHAR(50),
    sport_path NVARCHAR(100),
    sport_gender CHAR(1),
    IG_handle NVARCHAR(100),
    X_handle NVARCHAR(100),
    TT_handle NVARCHAR(100),
    follower_count INT,
    engagement_score SMALLINT
);