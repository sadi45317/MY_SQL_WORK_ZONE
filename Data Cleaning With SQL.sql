
-- Data Cleaning --

SELECT * 
FROM layoffs;

-- 1. Remove Duplicates 
-- 2. Standardize the Data
-- 3. Null Values or Blank Values 
-- 4. Remove any columns

CREATE table layoffs_staging 
Like layoffs;

SELECT * 
FROM layoffs_staging;

INSERT layoffs_staging
SELECT * 
From layoffs;

SELECT * ,
ROW_NUMBER()
 OVER( 
PARTITION BY company,location,industry,total_laid_off,percentage_laid_off,date ) AS row_num
FROM layoffs_staging;











CREATE TABLE `layoffs_staging2` (
  `company` text,
  `location` text,
  `industry` text,
  `total_laid_off` int DEFAULT NULL,
  `percentage_laid_off` text,
  `date` text,
  `stage` text,
  `country` text,
  `funds_raised_millions` int DEFAULT NULL,
    `row_num`  INT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

select* from layoffs_staging2
where row_num > 1;

INSERT INTO layoffs_staging2
SELECT * ,
ROW_NUMBER()
 OVER( 
PARTITION BY company,location,industry,total_laid_off,percentage_laid_off,date ) AS row_num
FROM layoffs_staging;


SELECT *
FROM layoffs_staging2;


SELECT * 
from layoffs_staging2;

WITH duplicate_cte AS 
(
SELECT * ,
ROW_NUMBER()
 OVER( 
PARTITION BY company,location,industry,total_laid_off,percentage_laid_off,date, stage, country, funds_raised_millions ) AS row_num
FROM layoffs_staging
) SELECT * 
FROM duplicate_cte
WHERE row_num > 1 ;

DELETE 
FROM layoffs_staging2
WHERE row_num > 1;



                                           -- 2. Standardize the Data
SELECT company, TRIM(company)
FROM layoffs_staging2;


UPDATE layoffs_staging2
SET company = trim(company);


 SELECT * 
 FROM layoffs_staging2
 WHERE industry LIKE 'Crypto%';
 
 UPDATE layoffs_staging2
 SET industry = 'Crypto'
 WHERE industry like 'Crypto%';
 
 
SELECT DISTINCT location
FROM layoffs_staging2
ORDER BY 1;

SELECT DISTINCT COUNTRY
FROM layoffs_staging2
ORDER BY 1;

SELECT DISTINCT country, TRIM(Trailing '.' FROM country)
FROM layoffs_staging2;


UPDATE layoffs_staging2 
SET country = TRIM(Trailing '.' FROM country)
WHERE country LIKE 'United States%';

SELECT *
FROM layoffs_staging2;


SELECT `date` 
from layoffs_staging2;

UPDATE layoffs_staging2
SET `date` = str_to_date(`date`, '%m/%d/%Y');

ALTER TABLE layoffs_staging2
MODIFY COLUMN `date` DATE;

SELECT *
FROM layoffs_staging2;


-- REMOVE NULL VALUES --

SELECT * 
FROM layoffs_staging2 
WHERE total_laid_off IS NULL
AND percentage_laid_off IS NULL;

SELECT * 
FROM layoffs_staging2 
WHERE industry IS NULL
OR industry = ''; 

SELECT T1.INDUSTRY, T2.INDUSTRY 
FROM layoffs_staging2 t1
JOIN layoffs_staging2 t2
ON t1.company = t2.company
WHERE (t1.industry IS NULL OR t1.industry = '')
AND t2.industry IS NOT NULL;

UPDATE layoffs_staging2 t1
JOIN layoffs_staging2 t2
ON t1.company = t2.company
SET t1.industry = t2.industry
WHERE t1.industry IS NULL 
AND t2.industry IS NOT NULL;

UPDATE layoffs_staging2
SET industry = null
WHERE industry = '';

SELECT * 
FROM layoffs_staging2
WHERE industry is NULL
 OR industry = '';

DELETE 
FROM layoffs_staging2
WHERE total_laid_off IS NULL
AND percentage_laid_off IS NULL;

SELECT *
FROM layoffs_staging2
WHERE total_laid_off IS NULL
AND percentage_laid_off IS NULL;


-- Remove Any Columns --

ALTER TABLE layoffs_staging2
DROP COLUMN row_num;

SELECT * 
FROM layoffs_staging2;


