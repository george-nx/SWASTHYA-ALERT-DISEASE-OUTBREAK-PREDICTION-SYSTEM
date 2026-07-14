#============================================================================================+
#+==========================================================================================++
#| Swasthya Alert: Outbreak Surveillance and Reporting Delay Analysis                       ||
#+==========================================================================================++
#--------------------------------------------------------------------------------------------+
# Create Data Base swasthya_alert 
 CREATE DATABASE swasthya_alert;
# Use Swasthya_alert database
use swasthya_alert;
# Create data table 

CREATE TABLE IDSP_DATA (
    state VARCHAR(200),
    district VARCHAR(200),
    disease TEXT,

    cases BIGINT,
    deaths BIGINT,

    status VARCHAR(200),
    comments LONGTEXT,

    year INT,
    month INT,
    weekofyear INT,

    outbreak_month VARCHAR(50),
    outbreak_day VARCHAR(50),

    reporting_delay INT,

    season VARCHAR(50),

    Outbreak TINYINT, 
    Outbreak_Label VARCHAR(100)
);


# Load Data into Table

LOAD DATA INFILE
'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/IDSP_swasthya_alert_df.csv'
INTO TABLE IDSP_DATA
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS;
#-------------------+
# Dataset Overview
#-------------------+

# columns 
SHOW COLUMNS FROM IDSP_DATA;

# Total Records
SELECT COUNT(*) AS total_records
FROM IDSP_DATA;

# Total Cases and Deaths
SELECT
    SUM(cases) AS total_cases,
    SUM(deaths) AS total_deaths
FROM IDSP_DATA;

# Average Reporting delay
SELECT
    ROUND(AVG(reporting_delay), 2) AS average_reporting_delay
FROM IDSP_DATA;

#---------------------------+
# Disease Burden Analysis
#---------------------------+

# Top 5 diseses by cases
SELECT
    disease,
    SUM(cases) AS total_cases
FROM IDSP_DATA
GROUP BY disease
ORDER BY total_cases DESC
LIMIT 5;

# Top 5 Diseases by Deaths
SELECT
    disease,
    SUM(deaths) AS total_deaths
FROM IDSP_DATA
GROUP BY disease
ORDER BY total_deaths DESC
LIMIT 5;

# Top 5 Diseases with Highest Fatality Rates
SELECT
    disease,
    SUM(cases) AS total_cases,
    SUM(deaths) AS total_deaths,
    ROUND((SUM(deaths) / SUM(cases)) * 100, 2) AS fatality_rate
FROM IDSP_DATA
GROUP BY disease
HAVING total_cases > 0
ORDER BY fatality_rate DESC
LIMIT 5;

#  Disease-wise Average Reporting Delay

SELECT
    disease,
    ROUND(AVG(reporting_delay),2) AS avg_reporting_delay
FROM IDSP_DATA
GROUP BY disease
ORDER BY avg_reporting_delay DESC
LIMIT 5;

#--------------------------------+
#Geographic Outbreak Analysis
#--------------------------------+

# Top 5 States by Cases
SELECT
    state,
    SUM(cases) AS total_cases
FROM IDSP_DATA
GROUP BY state
ORDER BY total_cases DESC
LIMIT 5;


# Top 5 Districts by Cases
SELECT
    state,
    district,
    SUM(cases) AS total_cases
FROM IDSP_DATA
GROUP BY state, district
ORDER BY total_cases DESC
LIMIT 5;

# Top 5 States with Highest Reporting Delay 
 SELECT
    state,
    ROUND(AVG(reporting_delay), 2) AS avg_reporting_delay
FROM IDSP_DATA
GROUP BY state
ORDER BY avg_reporting_delay DESC
LIMIT 5;

# State-wise Highest Fatality Rate
SELECT
    state,
    SUM(cases) AS total_cases,
    SUM(deaths) AS total_deaths,
    ROUND((SUM(deaths) / SUM(cases)) * 100, 2) AS fatality_rate
FROM IDSP_DATA
GROUP BY state
HAVING total_cases > 0
ORDER BY fatality_rate DESC
LIMIT 5;

#-------------------------------+
# Temporal Trend Analysis
#-------------------------------+

# Year-wise Cases and Deaths
SELECT
    year,
    SUM(cases) AS total_cases,
    SUM(deaths) AS total_deaths
FROM IDSP_DATA
GROUP BY year
ORDER BY year;

# Month-wise Outbreak Trend and Reporting delay

SELECT
    month,
    outbreak_month,
    SUM(cases) AS total_cases,
    SUM(deaths) AS total_deaths,
    ROUND(AVG(reporting_delay), 2) AS avg_reporting_delay
FROM IDSP_DATA
GROUP BY month, outbreak_month
ORDER BY month;

# Outbreak Distribution by Day of Week

SELECT
    outbreak_day,
    COUNT(*) AS outbreak_count,
    SUM(cases) AS total_cases,
    SUM(deaths) AS total_deaths,
    ROUND(AVG(reporting_delay),2) AS avg_reporting_delay
FROM IDSP_DATA
GROUP BY outbreak_day
ORDER BY total_cases DESC;

#-----------------------------------------+
# Seasonal Outbreak Analysis
#-----------------------------------------+

# Season-wise Disease Cases , deaths and Avg Reporting delay

SELECT
    season,
    SUM(cases) AS total_cases,
    SUM(deaths) AS total_deaths,
    ROUND(AVG(reporting_delay), 2) AS avg_reporting_delay
FROM IDSP_DATA
GROUP BY season
ORDER BY total_cases DESC;

#-------------------------------------+
# Outbreak Severity Assessment
#-------------------------------------+

# Outbreak Level Count
SELECT
    Outbreak,
    Outbreak_Label,
    COUNT(*) AS outbreak_count
FROM IDSP_DATA
GROUP BY Outbreak, Outbreak_Label
ORDER BY Outbreak;

#=============================================================================+
#=============================================================================+
#-----------------------------------------------------------------------------#










