-- CASE 12: ANALYTICAL QUERIES
-- 1. SELECT (8)
SELECT title, rating, imdb_rating, director FROM movies WHERE rating IN ('12+','16+') AND imdb_rating BETWEEN 7.5 AND 10 ORDER BY imdb_rating DESC LIMIT 10;
SELECT first_name, last_name, city, loyalty_points FROM customers WHERE city IN ('Алматы','Астана') AND NOT city='Шымкент' ORDER BY loyalty_points DESC LIMIT 15;
SELECT DISTINCT city FROM cinemas;
SELECT title, duration_min FROM movies WHERE title LIKE '%Дюна%' OR title LIKE '%Аватар%';
SELECT session_id, movie_id, start_time FROM sessions WHERE price_multiplier >= 1.5 AND start_time BETWEEN '2026-01-01' AND '2026-04-01' ORDER BY start_time LIMIT 10;
SELECT ticket_id, price, status FROM tickets WHERE price > 3000 ORDER BY price DESC LIMIT 10;
SELECT first_name, position, salary FROM employees WHERE salary BETWEEN 200000 AND 400000 AND position IN ('Кассир','Администратор') ORDER BY salary DESC;
SELECT first_name, last_name, loyalty_points FROM customers WHERE first_name LIKE 'А%' AND loyalty_points > 500 LIMIT 10;

-- 2. АГРЕГАТЫ (5)
SELECT COUNT(*) AS bookings_count, SUM(total_amount) AS total_revenue, AVG(total_amount) AS avg_check, MIN(total_amount) AS min_check, MAX(total_amount) AS max_check FROM bookings;
SELECT AVG(imdb_rating) AS avg_rating, MAX(duration_min) AS max_duration, MIN(duration_min) AS min_duration, COUNT(*) AS movies_count FROM movies;
SELECT COUNT(*) AS payments_count, SUM(amount) AS total_paid, AVG(amount) AS avg_payment FROM payments;
SELECT COUNT(*) AS seats_total, SUM(CASE WHEN seat_type='VIP' THEN 1 ELSE 0 END) AS vip_seats FROM seats;
SELECT COUNT(*) AS customers_count, SUM(loyalty_points) AS total_points, AVG(loyalty_points) AS avg_points, MAX(loyalty_points) AS max_points FROM customers;

-- 3. GROUP BY + HAVING (5)
SELECT c.name, COUNT(b.booking_id) AS bookings, SUM(b.total_amount) AS revenue FROM bookings b JOIN sessions s ON b.session_id=s.session_id JOIN halls h ON s.hall_id=h.hall_id JOIN cinemas c ON h.cinema_id=c.cinema_id GROUP BY c.name HAVING SUM(b.total_amount) > 500000 ORDER BY revenue DESC;
SELECT cu.city, COUNT(*) AS cnt, AVG(b.total_amount) AS avg_check FROM bookings b JOIN customers cu ON b.customer_id=cu.customer_id GROUP BY cu.city HAVING COUNT(*) > 20;
SELECT m.title, COUNT(s.session_id) AS sessions_count FROM movies m JOIN sessions s ON m.movie_id=s.movie_id WHERE s.status IN ('Завершен','Запланирован') GROUP BY m.title HAVING COUNT(s.session_id) > 5 ORDER BY sessions_count DESC;
SELECT g.name, SUM(t.price) AS genre_revenue FROM tickets t JOIN bookings b ON t.booking_id=b.booking_id JOIN sessions s ON b.session_id=s.session_id JOIN movies m ON s.movie_id=m.movie_id JOIN movie_genres mg ON m.movie_id=mg.movie_id JOIN genres g ON mg.genre_id=g.genre_id GROUP BY g.name HAVING SUM(t.price) > 100000 ORDER BY genre_revenue DESC;
SELECT tt.name, COUNT(*) AS sold, AVG(t.price) AS avg_price FROM tickets t JOIN ticket_types tt ON t.type_id=tt.type_id GROUP BY tt.name HAVING COUNT(*) > 100;

-- 4. JOIN (8, 2 с 3+ таблицами)
SELECT b.booking_id, cu.first_name, m.title, s.start_time, b.total_amount FROM bookings b INNER JOIN customers cu ON b.customer_id=cu.customer_id INNER JOIN sessions s ON b.session_id=s.session_id INNER JOIN movies m ON s.movie_id=m.movie_id LIMIT 10;
SELECT m.title, s.start_time FROM movies m LEFT JOIN sessions s ON m.movie_id=s.movie_id LIMIT 10;
SELECT h.name, s.session_id FROM sessions s RIGHT JOIN halls h ON s.hall_id=h.hall_id LIMIT 10;
SELECT cu.first_name, b.booking_id FROM customers cu LEFT JOIN bookings b ON cu.customer_id=b.customer_id UNION SELECT cu.first_name, b.booking_id FROM customers cu RIGHT JOIN bookings b ON cu.customer_id=b.customer_id LIMIT 15;
SELECT t.ticket_id, se.row_label, h.name AS hall, c.name AS cinema, t.price FROM tickets t JOIN seats se ON t.seat_id=se.seat_id JOIN halls h ON se.hall_id=h.hall_id JOIN cinemas c ON h.cinema_id=c.cinema_id LIMIT 10;
SELECT p.payment_id, cu.first_name, m.title, p.method, p.amount FROM payments p JOIN bookings b ON p.booking_id=b.booking_id JOIN customers cu ON b.customer_id=cu.customer_id JOIN sessions s ON b.session_id=s.session_id JOIN movies m ON s.movie_id=m.movie_id LIMIT 10;
SELECT ticket_id, price FROM tickets WHERE price >= 4500 UNION SELECT ticket_id, price FROM tickets WHERE price < 2000 LIMIT 10;
SELECT e.first_name, e.position, c.name AS cinema FROM employees e JOIN cinemas c ON e.cinema_id=c.cinema_id LIMIT 10;

-- 5. CASE (4)
SELECT first_name, loyalty_points, CASE WHEN loyalty_points >= 800 THEN 'VIP' WHEN loyalty_points >= 300 THEN 'Активный' WHEN loyalty_points >= 50 THEN 'Обычный' ELSE 'Новый' END AS segment FROM customers LIMIT 15;
SELECT session_id, start_time, CASE WHEN price_multiplier >= 1.5 THEN 'Прайм-тайм' WHEN price_multiplier < 1.0 THEN 'Утренний (скидка)' ELSE 'Обычный' END AS slot FROM sessions LIMIT 10;
SELECT title, imdb_rating, CASE WHEN imdb_rating >= 8.5 THEN 'Хит' WHEN imdb_rating >= 7.5 THEN 'Хороший' ELSE 'Средний' END AS category FROM movies;
SELECT ticket_id, price, CASE WHEN price >= 4500 THEN 'VIP + 200 баллов' WHEN price >= 2500 THEN 'Стандарт + 50 баллов' ELSE 'Эконом + 20 баллов' END AS bonus FROM tickets LIMIT 10;

-- 6. UPDATE / DELETE / ALTER / DROP
UPDATE customers SET loyalty_points = loyalty_points + 100 WHERE customer_id IN (SELECT customer_id FROM bookings WHERE total_amount > 10000);
UPDATE sessions SET status='Отменен' WHERE movie_id=5 AND start_time > '2026-04-01';
DELETE FROM bookings WHERE status='Отменен' AND booking_id NOT IN (SELECT booking_id FROM payments);
ALTER TABLE movies ADD COLUMN is_promo BOOLEAN DEFAULT FALSE;
ALTER TABLE customers ADD INDEX idx_phone (phone);
CREATE TABLE temp_demo (id INT); DROP TABLE temp_demo;
