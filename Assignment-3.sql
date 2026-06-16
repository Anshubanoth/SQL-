-- 1. display all customer details who have made more than 5 payments.
-- Join customer with payment, group by customer, and filter those with more than 5 payment records.
use sakila;

/*SELECT c.*
FROM customer c
JOIN payment p ON c.customer_id = p.customer_id
GROUP BY c.customer_id
HAVING COUNT(p.payment_id) > 5;
*/

-- 2. Find the names of actors who have acted in more than 10 films.
-- film_actor is the bridge table linking actors to films. We count how many films each actor appears in and filter above 10.
/*SELECT a.first_name, a.last_name, COUNT(*) AS total_films
FROM actor a
JOIN film_actor fa ON a.actor_id = fa.actor_id
GROUP BY a.actor_id, a.first_name, a.last_name
HAVING COUNT(*) > 10
ORDER BY total_films DESC;
*/

-- 3. Find the names of customers who never made a payment.
--  LEFT JOIN keeps all customers even if they have no matching payment. WHERE p.payment_id IS NULL isolates those with zero payments.
/*SELECT c.customer_id, c.first_name, c.last_name
FROM customer c
LEFT JOIN payment p ON c.customer_id = p.customer_id
WHERE p.payment_id IS NULL;
*/

-- 4. List all films whose rental rate is higher than the average rental rate of all films.
-- The subquery calculates the average rental rate across all films, then the outer query filters anything above it.
/*SELECT title, rental_rate
FROM film
WHERE rental_rate > (SELECT AVG(rental_rate) FROM film)
ORDER BY rental_rate DESC;
*/

-- 5. List the titles of films that were never rented.
-- You have to go through inventory first since rentals link to inventory items, not directly to films. NULL on rental means it was never picked up.
/*SELECT f.title
FROM film f
LEFT JOIN inventory i ON f.film_id = i.film_id
LEFT JOIN rental r ON i.inventory_id = r.inventory_id
WHERE r.rental_id IS NULL
ORDER BY f.title;
*/

-- 6. Display the customers who rented films in the same month as customer with ID 5.
-- The subquery pulls all months customer 5 rented in. The outer query finds everyone else who rented in those same months.
/*SELECT DISTINCT c.customer_id, c.first_name, c.last_name
FROM customer c
JOIN rental r ON c.customer_id = r.customer_id
WHERE MONTH(r.rental_date) IN (
    SELECT MONTH(rental_date)
    FROM rental
    WHERE customer_id = 5
)
AND c.customer_id != 5
ORDER BY c.customer_id;
*/

-- 7.  Find all staff members who handled a payment greater than the average payment amount.
-- Subquery gets the average payment amount. We then find staff members who processed at least one payment above that average.
/*SELECT DISTINCT s.staff_id, s.first_name, s.last_name
FROM staff s
JOIN payment p ON s.staff_id = p.staff_id
WHERE p.amount > (SELECT AVG(amount) FROM payment);
*/

-- 8. Show the title and rental duration of films whose rental duration is greater than the average.
-- Same subquery pattern — calculate average rental duration, then filter films that sit above it.
/*SELECT title, rental_duration
FROM film
WHERE rental_duration > (SELECT AVG(rental_duration) FROM film)
ORDER BY rental_duration DESC;
*/

-- 9. Find all customers who have the same address as customer with ID 1.
-- Subquery fetches the address_id of customer 1. Outer query finds anyone sharing that same address, excluding customer 1 themselves.
/*SELECT c.customer_id, c.first_name, c.last_name, c.address_id
FROM customer c
WHERE c.address_id = (
    SELECT address_id 
    FROM customer 
    WHERE customer_id = 1
)
AND c.customer_id != 1;
*/

-- 10.  List all payments that are greater than the average of all payments.
-- Straightforward subquery — average amount is calculated first, then we list every payment that beats it.
/*SELECT payment_id, customer_id, staff_id, amount, payment_date
FROM payment
WHERE amount > (SELECT AVG(amount) FROM payment)
ORDER BY amount DESC;
*/