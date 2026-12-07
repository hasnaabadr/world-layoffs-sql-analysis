-- Data Cleaning

-- 1.remove duplicates
-- 2.standarize the data
-- 3. handle nulls and blank values  
-- 4.remove any irrelevant columns RAWS if possible

SELECT * 
FROM layoffs;

-- create saging table to preserve a copy of the raw data
CREATE TABLE layoffs_staging
LIKE layoffs;


SELECT * 
FROM layoffs_staging;


INSERT layoffs_staging
SELECT *
FROM layoffs;

SELECT * 
FROM layoffs_staging;


-- 1. remove duplicates



WITH duplicates_cte AS
(
SELECT *,
ROW_NUMBER() OVER (PARTITION BY company,location,industry,total_laid_off,percentage_laid_off,`date`,stage,country,funds_raised_millions) AS row_num
FROM layoffs_staging
)
SELECT *
FROM duplicates_cte
WHERE row_num>1;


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
  `row_num` INT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

SELECT * 
FROM layoffs_staging2;

INSERT INTO layoffs_staging2
SELECT *,
ROW_NUMBER() OVER (PARTITION BY company,location,industry,total_laid_off,percentage_laid_off,`date`,stage,country,funds_raised_millions) AS row_num
FROM layoffs_staging;

SELECT * 
FROM layoffs_staging2;

SELECT * 
FROM layoffs_staging2
WHERE row_num>1;

DELETE 
FROM layoffs_staging2
WHERE row_num>1;

SELECT * 
FROM layoffs_staging2
WHERE row_num>1;

-- 2-standardizing data (finding issues in the data and solve it)

SELECT * 
FROM layoffs_staging2;

SELECT company, TRIM(company)
FROM layoffs_staging2;


UPDATE layoffs_staging2
SET company=TRIM(company);


SELECT DISTINCT industry 
FROM layoffs_staging2
ORDER BY 1;


SELECT  *
FROM layoffs_staging2
WHERE industry LIKE 'Crypto%';

UPDATE layoffs_staging2 
SET industry='Crypto'
WHERE industry LIKE 'Crypto%';

SELECT  *
FROM layoffs_staging2
WHERE industry LIKE 'Crypto%';



SELECT DISTINCT location 
FROM layoffs_staging2
ORDER BY 1;

UPDATE layoffs_staging2 
SET location='Dusseldorf'
WHERE location LIKE 'DÃ¼sseldorf';


SELECT DISTINCT  country
FROM layoffs_staging2
ORDER BY 1;

SELECT DISTINCT  *
FROM layoffs_staging2
WHERE country LIKE 'United States%';

SELECT DISTINCT  country, TRIM(TRAILING '.' FROM country)
FROM layoffs_staging2
ORDER BY 1;

UPDATE layoffs_staging2 
SET country='United States'
WHERE country LIKE 'United States%';

SELECT `date`,
str_to_date(`date`,'%m/%d/%Y')
FROM layoffs_staging2;


UPDATE layoffs_staging2
SET `date`=str_to_date(`date`,'%m/%d/%Y');

ALTER TABLE layoffs_staging2
MODIFY COLUMN `date` DATE;

-- 3.handle nulls and blank values

SELECT *
FROM layoffs_staging2;

SELECT DISTINCT industry 
FROM layoffs_staging2
ORDER BY 1;

SELECT *
FROM layoffs_staging2
WHERE industry IS NULL OR industry='';

SELECT *
FROM layoffs_staging2 AS t1
JOIN layoffs_staging2 AS t2
	ON t1.company=t2.company
WHERE t1.industry IS NULL OR t1.industry='';

UPDATE layoffs_staging2
SET industry =NULL
WHERE industry='';

UPDATE layoffs_staging2 AS t1
JOIN layoffs_staging2 AS t2
	ON t1.company=t2.company
SET t1.industry=t2.industry
WHERE t1.industry IS NULL
AND t2.industry IS NOT NULL;


-- 4.remove any irrelevant columns RAWS if possible
SELECT *
FROM layoffs_staging2
WHERE total_laid_off IS NULL 
AND  percentage_laid_off IS NULL;


DELETE
FROM layoffs_staging2
WHERE total_laid_off IS NULL 
AND  percentage_laid_off IS NULL;

ALTER TABLE layoffs_staging2
DROP COLUMN row_num;
