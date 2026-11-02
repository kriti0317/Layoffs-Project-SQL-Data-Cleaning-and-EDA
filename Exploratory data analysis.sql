-- Exploratory Data Analysis

Select * 
from layoffs_stagging2;

select max(total_laid_off), max(percentage_laid_off)
from layoffs_stagging2;

select * 
from layoffs_stagging2
where percentage_laid_off=1
order by total_laid_off desc;

select company , sum(total_laid_off)
from layoffs_stagging2
Group by company
Order by 2 desc;


select industry , sum(total_laid_off)
from layoffs_stagging2
Group by industry
Order by 2 desc;

select country , sum(total_laid_off)
from layoffs_stagging2
Group by country
Order by 2 desc;

select EXTRACT(YEAR FROM date) , sum(total_laid_off)
from layoffs_stagging2
Group by EXTRACT(YEAR FROM date)
Order by 2 desc;

select stage , sum(total_laid_off)
from layoffs_stagging2
Group by stage
Order by 2 desc;

select country , sum(percentage_laid_off)
from layoffs_stagging2
Group by country
Order by 2 desc;

select company , sum(percentage_laid_off)
from layoffs_stagging2
Group by company
Order by 2 desc;

--Rolling total
--To_Char : gives year and month format

select TO_CHAR(date, 'YYYY-MM') AS year_month,
sum(total_laid_off)
from layoffs_stagging2
where TO_CHAR(date, 'YYYY-MM') Is Not Null
Group by  year_month

Order by 2 desc;

With Rolling_total as
(
select TO_CHAR(date, 'YYYY-MM') AS year_month,
sum(total_laid_off) as total_off
from layoffs_stagging2
where TO_CHAR(date, 'YYYY-MM') Is Not Null
Group by  year_month

Order by 2 desc
)
select year_month, sum(total_off) Over(order by year_month) as rolling_total
from Rolling_total;

select company ,Extract(Year From date),  sum(total_laid_off)
from layoffs_stagging2
Group by company, Extract(Year From date)
Order by 3 desc;

--Rank 

with Company_year (company, years, total_off) as
(
select company ,Extract(Year From date),  sum(total_laid_off)
from layoffs_stagging2
Group by company, Extract(Year From date)

)
select *,
Dense_rank() Over(Partition by years order by total_off) as Rankin
from Company_year
where years is not null;

WITH company_year AS (
    SELECT
        company,
        EXTRACT(YEAR FROM date) AS years,
        SUM(total_laid_off) AS total_off
    FROM layoffs_stagging2
    GROUP BY company, EXTRACT(YEAR FROM date)
),
company_year_rank AS (
    SELECT *,
        DENSE_RANK() OVER (
            PARTITION BY years
            ORDER BY total_off DESC
        ) AS ranking
    FROM company_year
    WHERE years IS NOT NULL
)
SELECT *
FROM company_year_rank
WHERE ranking <= 5 and 
total_off is not null;