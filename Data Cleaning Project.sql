--Data Cleaning Project

-- CREATE TABLE layoffs (
--     company VARCHAR(100),
--     location VARCHAR(100),
--     industry VARCHAR(100),
--     total_laid_off INT,
--     percentage_laid_off DECIMAL(5,2),
--     date DATE,
--     stage VARCHAR(50),
--     country VARCHAR(100),
--     funds_raised_millions DECIMAL(10,2)
-- )

select * 
from layoffs;

--copying rows and column from layoffs so that we can have original one too
DROP TABLE IF EXISTS layoffs_staging;

CREATE TABLE layoffs_staging
(LIKE layoffs);

--  inserting data
INSERT INTO layoffs_staging
SELECT *
FROM layoffs;

select * 
from layoffs_staging;

--1. Remove Duplicates

select *,  
row_number() Over(Partition by company,
                            location,
                            industry,
                            total_laid_off,
                            percentage_laid_off,
                            stage,
                            country,
                            funds_raised_millions,
							"date")
from layoffs_staging;

with duplicate_CTE AS
(
select *,  
row_number() Over(Partition by company,
                            location,
                            industry,
                            total_laid_off,
                            percentage_laid_off,
                            stage,
                            country,
                            funds_raised_millions,
							"date") AS row_num
from layoffs_staging

)
select *
from duplicate_CTE
WHERE row_num > 1;


-- with duplicate_CTE AS
-- (
-- select *,  
-- row_number() Over(Partition by company,
--                             location,
--                             industry,
--                             total_laid_off,
--                             percentage_laid_off,
--                             stage,
--                             country,
--                             funds_raised_millions,
-- 							"date") AS row_num
-- from layoffs_staging

-- )
-- Delete 
-- from duplicate_CTE
-- WHERE row_num > 1;

--copying the result into staging two database
-- because delete works on the real table but cte is just a query itself
-- so delete won't work 

-- we can do this


-- WITH duplicate_cte AS (
--     SELECT ctid,
--            ROW_NUMBER() OVER (
--                PARTITION BY company,
--                             industry,
--                             total_laid_off,
--                             percentage_laid_off,
--                             "date"
--                ORDER BY company
--            ) AS row_num
--     FROM layoffs_staging
-- )
-- DELETE FROM layoffs_staging
-- WHERE ctid IN (
--     SELECT ctid
--     FROM duplicate_cte
--     WHERE row_num > 1
-- );

-- or we can copy into new table

DROP TABLE IF EXISTS layoffs_stagging2;
CREATE TABLE layoffs_stagging2(
    company VARCHAR(100),
    location VARCHAR(100),
    industry VARCHAR(100),
    total_laid_off INT,
    percentage_laid_off DECIMAL(5,2),
    date DATE,
    stage VARCHAR(50),
    country VARCHAR(100),
    funds_raised_millions DECIMAL(10,2),
	row_num INT
)
;

select * 
from layoffs_stagging2;

Insert Into layoffs_stagging2

select *,  
row_number() Over(Partition by company,
                            location,
                            industry,
                            total_laid_off,
                            percentage_laid_off,
                            stage,
                            country,
                            funds_raised_millions,
							"date") AS row_num
from layoffs_staging;

select * 
from layoffs_stagging2
where row_num > 1;

Delete 
from layoffs_stagging2
where row_num > 1;

select * 
from layoffs_stagging2
;

SELECT COUNT(*) FROM layoffs;
SELECT COUNT(*) FROM layoffs_staging;
select count(*) from layoffs_stagging2;


-- 2. Standardizing Data : finding issues in data and fixing it

select company, Trim(company)
from layoffs_stagging2;

Update layoffs_stagging2
set company = Trim(company);


select Distinct industry
from layoffs_stagging2
order by 1;

select *
from layoffs_stagging2
where industry like 'Crypto%';

Update layoffs_stagging2
Set industry = 'Crypto'
where industry like 'Crypto%' ;

select Distinct industry
from layoffs_stagging2;

select Distinct location
from layoffs_stagging2
order by 1;

--Trailing : coming at the end it remove . , like this  
select Distinct country, Trim(Trailing '.' from country)
from layoffs_stagging2
;

Update layoffs_stagging2
Set country = Trim(Trailing '.' from country)
where country like 'United States%';

--text to date

-- select "date",
-- TO_DATE("date", 'MM/DD/YYYY')
--from layoffs_stagging2

select date from layoffs_stagging2;

--formatting date
-- Alter c
-- Modify  column "date" Date;

--Handling null values and blank values

select * 
from layoffs_stagging2
 where total_laid_off Is Null
 and percentage_laid_off Is Null;

select *
from layoffs_stagging2
 where industry Is Null
 or industry = '';

 select *
from layoffs_stagging2
where company = 'Airbnb';

select st2.industry, t2.industry
from layoffs_stagging2 as st2
join layoffs_stagging2 t2
	on st2.company=t2.company
	and st2.location = t2.location
where (st2.industry Is Null or st2.industry = '')
and t2.industry Is Not Null;

Update  layoffs_stagging2
set industry = Null
where industry = '';

-- UPDATE layoffs_stagging2 AS st2
-- JOIN layoffs_stagging2 AS t2
--     ON st2.company = t2.company
-- SET st2.industry = t2.industry
-- WHERE st2.industry IS NULL
--   AND t2.industry IS NOT NULL;

UPDATE layoffs_stagging2 AS st2
SET industry = t2.industry
FROM layoffs_stagging2 AS t2
WHERE st2.company = t2.company
  AND st2.industry IS NULL
  AND t2.industry IS NOT NULL;

select *
from layoffs_stagging2
where company = 'Airbnb';

delete
from layoffs_stagging2
where total_laid_off Is Null
and percentage_laid_off Is Null;

Alter table layoffs_stagging2
Drop Column row_num;



select *
from layoffs_stagging2