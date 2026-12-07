# World Layoffs – SQL Data Analysis

## Project Overview

An end-to-end SQL project focused on cleaning and exploring global layoffs data using MySQL.

The project covers data preparation, data quality checks, and exploratory analysis to identify layoff trends across companies, industries, countries, and years.

## Tools Used

- MySQL
- MySQL Workbench

## Project Workflow

### 1. Data Cleaning

- Created staging tables to preserve the original dataset.
- Identified and removed duplicate records using `ROW_NUMBER()`.
- Standardized company names, industry values, locations, and country names.
- Handled missing and blank industry values using self-joins.
- Converted date values into the DATE data type.
- Removed records with missing layoff information.

[View Data Cleaning SQL Script](sql/01_data_cleaning.sql)

### 2. Exploratory Data Analysis (EDA)

Explored the cleaned dataset to investigate:

- Layoffs by company, industry, and country.
- Yearly layoff trends.
- Layoffs by company funding stage.
- Companies with 100% layoffs.
- Monthly layoffs and cumulative rolling totals.
- Top 5 companies with the highest layoffs each year.

[View EDA SQL Script](sql/02_exploratory_data_analysis.sql)

## Key SQL Concepts

- Aggregate Functions
- GROUP BY and ORDER BY
- Common Table Expressions (CTEs)
- Window Functions
- ROW_NUMBER() and DENSE_RANK()
- PARTITION BY
- Self-Joins
- Date Functions

## Project Files

- [Original Dataset](layoffs.csv)
- [Data Cleaning Script](sql%20data%20cleaning%20project%20%28world%20layoffs%29.sql)
- [Exploratory Data Analysis Script](EDA%20%28world%20layoffs%29.sql)

## How to Run

1. Import the original CSV dataset into MySQL Workbench as `layoffs`.
2. Run `01_data_cleaning.sql`.
3. Run `02_exploratory_data_analysis.sql`.

**Note:** The EDA script depends on the cleaned `layoffs_staging2` table created during the data cleaning process.
