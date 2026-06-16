-- 1. Identify if there are duplicates in Customer table. Don't use customer id to check the duplicates
-- Duplicates in Customer table, We group by all identifying columns except customer_id and use HAVING COUNT(*) > 1 to catch any rows where the same person appears more than once.
USE sakila;
/*SELECT first_name, last_name, email, address_id, COUNT(*) AS duplicate_count
FROM customer
GROUP BY first_name, last_name, email, address_id
HAVING COUNT(*) > 1;
*/

-- 2. Number of times letter 'a' is repeated in film descriptions
-- Letter 'a' count in descriptions The trick here is LENGTH(description) - LENGTH(REPLACE(description, 'a', '')).
-- Removing all as and comparing the length difference tells you exactly how many were there. LOWER() makes it case-insensitive.
/*SELECT 
    SUM(LENGTH(description) - LENGTH(REPLACE(LOWER(description), 'a', ''))) AS total_a_count
FROM film;
*/

-- 3.  Number of times each vowel is repeated in film descriptions
--  Each vowel count in descriptions Same logic as Q2, just repeated for each vowel — a, e, i, o, u — in separate columns so you see all five counts in one row.
/*SELECT
    SUM(LENGTH(description) - LENGTH(REPLACE(LOWER(description), 'a', ''))) AS a_count,
    SUM(LENGTH(description) - LENGTH(REPLACE(LOWER(description), 'e', ''))) AS e_count,
    SUM(LENGTH(description) - LENGTH(REPLACE(LOWER(description), 'i', ''))) AS i_count,
    SUM(LENGTH(description) - LENGTH(REPLACE(LOWER(description), 'o', ''))) AS o_count,
    SUM(LENGTH(description) - LENGTH(REPLACE(LOWER(description), 'u', ''))) AS u_count
FROM film;
*/


-- 4. Display the payments made by each customer Month Wise, Year wise, Week wise.
-- Payments month/year/week wise, We join payment and customer, then use MONTH(), YEAR(), or WEEK() functions to group payments into the right time bucket. SUM(amount) gives total money, COUNT(*) gives total transactions.
-- Month wise
/*SELECT 
    c.first_name, c.last_name,
    MONTHNAME(p.payment_date) AS month_name,
    MONTH(p.payment_date) AS month_number,
    COUNT(*) AS total_payments,
    SUM(p.amount) AS total_amount
FROM payment p
JOIN customer c ON p.customer_id = c.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name, MONTH(p.payment_date), MONTHNAME(p.payment_date)
ORDER BY c.last_name, month_number;
*/

-- Year wise
/*SELECT 
    c.first_name, c.last_name,
    YEAR(p.payment_date) AS year,
    COUNT(*) AS total_payments,
    SUM(p.amount) AS total_amount
FROM payment p
JOIN customer c ON p.customer_id = c.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name, YEAR(p.payment_date)
ORDER BY c.last_name, year;
*/

-- Week wise
/*SELECT 
    c.first_name, c.last_name,
    WEEK(p.payment_date) AS week_number,
    COUNT(*) AS total_payments,
    SUM(p.amount) AS total_amount
FROM payment p
JOIN customer c ON p.customer_id = c.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name, WEEK(p.payment_date)
ORDER BY c.last_name, week_number;
*/

-- 5. Check if any given year is a leap year or not. You need not consider any table from sakila database. Write within the select query with hardcoded date
--  Leap year check , A year is a leap year if it's divisible by 4 but not 100, OR divisible by 400. We hardcode the year directly in SELECT with a CASE statement — no table needed at all.
/*SELECT 
    2024 AS year,
    CASE 
        WHEN (2024 % 4 = 0 AND 2024 % 100 != 0) OR (2024 % 400 = 0)
        THEN 'Leap Year'
        ELSE 'Not a Leap Year'
    END AS result;
    */
    
    -- 6. Display number of days remaining in the current year from today.
    -- Days remaining in current year: DATEDIFF calculates the difference between two dates in days. We build December 31st of the current year dynamically using CONCAT + YEAR(CURDATE()) and subtract today from it.
    /*SELECT 
    DATEDIFF(DATE(CONCAT(YEAR(CURDATE()), '-12-31')), CURDATE()) AS days_remaining;
    */
    
    -- 7. Display quarter number(Q1,Q2,Q3,Q4) for the payment dates from payment table.
    -- Quarter number for payment dates: MySQL's built-in QUARTER() function returns 1 through 4. We wrap it with CONCAT('Q', ...) to format it as Q1, Q2, Q3, Q4.
    /*SELECT 
    payment_id,
    payment_date,
    CONCAT('Q', QUARTER(payment_date)) AS quarter
FROM payment
ORDER BY payment_date;
*/


-- 8.  Display the age in year, months, days based on your date of birth. 
-- Age in years, months, days: TIMESTAMPDIFF(YEAR, dob, today) gives full years. For months, we take the total month difference and apply % 12 to strip out the years. For days, we calculate how far we are past the last complete month using DATE_ADD and DATEDIFF.
-- For example: 21 years, 4 months, 12 days
/*SELECT
    CONCAT(
        TIMESTAMPDIFF(YEAR, '2000-05-15', CURDATE()), ' years, ',
        TIMESTAMPDIFF(MONTH, '2000-05-15', CURDATE()) % 12, ' months, ',
        DATEDIFF(CURDATE(), 
            DATE_ADD('2000-05-15', 
                INTERVAL TIMESTAMPDIFF(MONTH, '2000-05-15', CURDATE()) MONTH)
        ), ' days'
    ) AS age;
    */
    
    


