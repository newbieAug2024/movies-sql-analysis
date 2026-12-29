-- ============================================
-- TMDB Movies Data Analysis
-- Tool: SQLite (DB Browser)
-- Author: Pooja
-- ============================================


-- --------------------------------------------
-- STEP 1: Data Cleaning
-- --------------------------------------------

-- Check total rows
SELECT COUNT(*) FROM movies;

-- Preview data
SELECT * FROM movies LIMIT 5;

-- Delete fake header row that got imported as data
SELECT * FROM movies WHERE c1 = 'budget';  -- verify only 1 row
DELETE FROM movies WHERE c1 = 'budget';

-- Verify clean data
SELECT COUNT(*) FROM movies;


-- --------------------------------------------
-- QUESTION 1: Top 10 Highest Grossing Movies
-- --------------------------------------------

SELECT title, revenue
FROM movies
ORDER BY CAST(revenue AS INTEGER) DESC
LIMIT 10;


-- --------------------------------------------
-- QUESTION 2: Which Genres Have Highest Ratings?
-- --------------------------------------------

SELECT 'Action' AS genre, ROUND(AVG(CAST(vote_average AS DECIMAL(10,2))), 2) AS avg_rating, COUNT(*) AS total_movies FROM movies WHERE genres LIKE '%Action%' AND vote_average != '0'
UNION ALL
SELECT 'Comedy', ROUND(AVG(CAST(vote_average AS DECIMAL(10,2))), 2), COUNT(*) FROM movies WHERE genres LIKE '%Comedy%' AND vote_average != '0'
UNION ALL
SELECT 'Drama', ROUND(AVG(CAST(vote_average AS DECIMAL(10,2))), 2), COUNT(*) FROM movies WHERE genres LIKE '%Drama%' AND vote_average != '0'
UNION ALL
SELECT 'Thriller', ROUND(AVG(CAST(vote_average AS DECIMAL(10,2))), 2), COUNT(*) FROM movies WHERE genres LIKE '%Thriller%' AND vote_average != '0'
UNION ALL
SELECT 'Horror', ROUND(AVG(CAST(vote_average AS DECIMAL(10,2))), 2), COUNT(*) FROM movies WHERE genres LIKE '%Horror%' AND vote_average != '0'
UNION ALL
SELECT 'Romance', ROUND(AVG(CAST(vote_average AS DECIMAL(10,2))), 2), COUNT(*) FROM movies WHERE genres LIKE '%Romance%' AND vote_average != '0'
UNION ALL
SELECT 'Documentary', ROUND(AVG(CAST(vote_average AS DECIMAL(10,2))), 2), COUNT(*) FROM movies WHERE genres LIKE '%Documentary%' AND vote_average != '0'
UNION ALL
SELECT 'Animation', ROUND(AVG(CAST(vote_average AS DECIMAL(10,2))), 2), COUNT(*) FROM movies WHERE genres LIKE '%Animation%' AND vote_average != '0'
ORDER BY avg_rating DESC;


-- --------------------------------------------
-- QUESTION 3: Hidden Gems (High Rating, Low Revenue)
-- --------------------------------------------

SELECT title,
       CAST(vote_average AS DECIMAL(10,2)) AS rating,
       CAST(revenue AS INTEGER) AS revenue
FROM movies
WHERE CAST(vote_average AS DECIMAL(10,2)) >= 7.5
AND CAST(revenue AS INTEGER) < 1000000
AND CAST(revenue AS INTEGER) > 0
AND CAST(vote_count AS INTEGER) >= 50
ORDER BY rating DESC
LIMIT 10;


-- --------------------------------------------
-- QUESTION 4: Which Year Had the Most Releases?
-- --------------------------------------------

SELECT strftime('%Y', release_date) AS release_year,
       COUNT(title) AS total_movies
FROM movies
GROUP BY strftime('%Y', release_date)
ORDER BY total_movies DESC
LIMIT 1;


-- --------------------------------------------
-- QUESTION 5: Do Bigger Budgets Mean More Revenue?
-- --------------------------------------------

SELECT
    CASE
        WHEN CAST(budget AS INTEGER) < 10000000 THEN '1. Low (under $10M)'
        WHEN CAST(budget AS INTEGER) < 50000000 THEN '2. Medium ($10M-$50M)'
        WHEN CAST(budget AS INTEGER) < 100000000 THEN '3. High ($50M-$100M)'
        ELSE '4. Blockbuster (over $100M)'
    END AS budget_category,
    COUNT(*) AS total_movies,
    ROUND(AVG(CAST(revenue AS INTEGER))) AS avg_revenue
FROM movies
WHERE CAST(budget AS INTEGER) > 0
AND CAST(revenue AS INTEGER) > 0
GROUP BY budget_category
ORDER BY budget_category;
