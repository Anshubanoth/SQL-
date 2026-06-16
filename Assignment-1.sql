create database sakila;
use sakila;

show tables;

-- First name starts with 'J' and who are active
/*select * from actor;
SELECT *
FROM customer
WHERE first_name LIKE 'J%'
AND active = 1;   -- ( Means active customers only)
*/

-- Title contains ACTION OR description contains WAR
/*SELECT *
FROM film
WHERE title LIKE '%ACTION%'
OR description LIKE '%WAR%';
*/


-- Last name is not SMITH and Whose first name ends with 'a'
/*SELECT*
FROM customer
WHERE last_name NOT  LIKE'SMITH'
AND first_name LIKE '%a';  -- if % is before the letter that means it ends with that letter or if it is after the letter then it starts with that letter
*/


-- films where the rental rate is greater than 3.0 and the replacement cost is not null.
/*SELECT*
FROM film
WHERE rental_rate >  3.0
AND replacement_cost IS NOT NULL;
*/

-- customers exist in each store who have active status = 1
/*SELECT store_id, COUNT(*) AS total_customers
FROM customer
WHERE active = 1     -- ( WHERE filters rows BEFORE grouping)
group by store_id;   -- ( Group by where it groups rows together)
 */
 
 -- Show distinct film ratings available in the film table
 /*SELECT DISTINCT rating  -- (DISTINCT removes duplicates )
FROM film;
*/

-- Find the number of films for each rental duration where the average length is more than 100 minutes
/*SELECT rental_duration,
COUNT(*) AS total_films,
AVG(length) AS avg_length  
FROM film
GROUP BY rental_duration
HAVING AVG(length) =100;  -- ( HAVING filters AFTER grouping)
*/

-- Payment dates and total amount paid per date where more than 100 payments made
/*SELECT payment_date,
SUM(amount) AS total_amount,
COUNT(*) AS total_payments
FROM payment
GROUP BY payment_date
HAVING COUNT(*) > 100;
*/

--  Find customers whose email address is null or ends with '.org'
/*SELECT *
FROM customer
WHERE email IS NULL
OR email LIKE '%.org';
*/


--  List all films with rating 'PG' or 'G', and order them by rental rate in descending order
/*SELECT *
FROM film
WHERE rating IN ('PG' , 'G')
ORDER BY rental_rate DESC;
*/

-- Count how many films exist for each length where the film title starts with 'T' and the count is more than 5
/*SELECT length, COUNT(*) AS total_films
FROM film
WHERE title LIKE 'T%'
GROUP BY length
HAVING  COUNT(*) > 5;
*/

--  List all actors who have appeared in more than 10 films
/*SELECT a.actor_id, a.first_name, a.last_name, COUNT(*) AS total_films
FROM actor a
JOIN film_actor fa ON a.actor_id = fa.actor_id
GROUP BY a.actor_id, a.first_name, a.last_name
HAVING COUNT(*) > 10
ORDER BY total_films DESC;
*/

-- Find the top 5 films with the highest rental rates and longest lengths combined, ordering by rental rate first and length second
/*SELECT title, rental_rate, length
FROM film
ORDER BY rental_rate DESC, length DESC
LIMIT 5;
*/

-- Show all customers along with the total number of rentals they have made, ordered from most to least rentals
/*SELECT c.customer_id, c.first_name, c.last_name, COUNT(r.rental_id) AS total_rentals
FROM customer c
LEFT JOIN rental r ON c.customer_id = r.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name
ORDER BY total_rentals DESC;
*/

-- List the film titles that have never been rented

/*SELECT f.title
FROM film f
LEFT JOIN inventory i ON f.film_id = i.film_id
LEFT JOIN rental r ON i.inventory_id = r.inventory_id
WHERE r.rental_id IS NULL
ORDER BY f.title;
*/