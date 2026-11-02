# Layoffs Data Cleaning and Exploratory Data Analysis (SQL)

A simple SQL project where I cleaned a raw layoffs dataset and then explored it to find trends in company layoffs.

## Dataset

The data is a layoffs dataset (`layoffs.csv`) with about 2,360 rows. Columns include company, location, industry, total laid off, percentage laid off, date, stage, country and funds raised (in millions).

## Project 1: Data Cleaning

I kept the original table safe by working on copies (staging tables), then cleaned the data step by step:

- Created staging tables so the raw data stays untouched
- Found and removed duplicates using `ROW_NUMBER()` with a CTE
- Standardized the data (trimmed company names, merged similar industries like "Crypto", removed the trailing "." from country names)
- Handled null and blank values, filling missing industries from other rows of the same company
- Deleted rows with no layoff data and dropped the helper column

## Project 2: Exploratory Data Analysis

On the cleaned data I looked at:

- Maximum layoffs and companies that laid off 100% of their staff
- Total layoffs by company, industry, country, year and funding stage
- Monthly layoffs and a rolling total using `TO_CHAR` and window functions
- Top 5 companies with the most layoffs each year using `DENSE_RANK()`

## SQL concepts used

CTEs, window functions (`ROW_NUMBER`, `DENSE_RANK`, rolling `SUM`), `GROUP BY`, `JOIN`, `UPDATE`, `DELETE`, `TRIM`, `EXTRACT`, `TO_CHAR`

## Tools

PostgreSQL (pgAdmin)
