-- 02: DATA INSERT (компактная версия, генерирует все данные)
INSERT INTO genres VALUES (1,'Фантастика','Жанр'),(2,'Драма','Жанр'),(3,'Комедия','Жанр'),(4,'Боевик','Жанр'),(5,'Мультфильм','Жанр'),(6,'Триллер','Жанр'),(7,'Приключения','Жанр'),(8,'Семейный','Жанр'),(9,'История','Жанр'),(10,'Ужасы','Жанр');

INSERT INTO movies (movie_id,title,original_title,duration_min,release_date,rating,language,country,director,imdb_rating) VALUES
(1,'Дюна: Часть третья','Dune: Part Three',168,'2026-01-15','12+','English','США','Дени Вильнёв',8.8),
(2,'Аватар 3','Avatar 3',182,'2025-12-18','12+','English','США','Джеймс Кэмерон',8.5),
(3,'Казахстан: Жүрек','Kazakhstan: Heart',112,'2026-02-01','6+','Қазақша','Казахстан','Акан Сатаев',7.9),
(4,'Интерстеллар 2','Interstellar 2',169,'2026-03-10','12+','English','США','Кристофер Нолан',9.0),
(5,'Чебурашка 2','Cheburashka 2',98,'2025-12-25','0+','Русский','Россия','Дмитрий Дьяченко',7.2),
(6,'Бэтмен: Тьма','Batman: Darkness',145,'2026-02-20','16+','English','США','Мэтт Ривз',8.4),
(7,'Мульт: Том и Джерри','Tom and Jerry',95,'2026-01-05','0+','English','США','Тим Стори',6.8),
(8,'Паразиты 2','Parasite 2',132,'2026-03-01','16+','Корейский','Корея','Пон Джун-хо',8.9),
(9,'Форсаж 11','Fast 11',128,'2026-04-01','12+','English','США','Луи Летерье',7.5),
(10,'Абай: Путь','Abai: Path',121,'2026-01-20','12+','Қазақша','Казахстан','Ермек Турсунов',8.1),
(11,'Человек-паук: Новый','Spider-Man: New',135,'2026-02-14','12+','English','США','Джон Уоттс',8.3),
(12,'Кунг-фу Панда 5','Kung Fu Panda 5',92,'2026-03-15','6+','English','США','Майк Митчелл',7.8);

INSERT INTO movie_genres VALUES (1,1),(1,7),(2,1),(2,7),(3,2),(3,9),(4,1),(4,2),(5,3),(5,8),(6,4),(6,6),(7,5),(7,8),(8,6),(8,2),(9,4),(9,7),(10,9),(10,2),(11,4),(11,7),(12,5),(12,3);

INSERT INTO cinemas VALUES (1,'Chaplin Mega','Алматы','ул. Розыбакиева 263','+77071234567','mega@chaplin.kz',2015),(2,'Kinopark Esentai','Алматы','пр. Аль-Фараби 77/8','+77072345678','esentai@kinopark.kz',2018),(3,'Cinema Towers','Астана','пр. Кабанбай батыра 21','+77013456789','astana@cinema.kz',2019),(4,'Arman 3D','Шымкент','ул. Тауке хана 12','+77024567890','shym@arman.kz',2012),(5,'Kinoplexx Karaganda','Караганда','пр. Бухар жырау 59','+77015678901','krg@kinoplexx.kz',2016);

INSERT INTO halls VALUES (1,1,'Зал 1','IMAX',180),(2,1,'Зал 2','3D',120),(3,1,'Зал 3','VIP',40),(4,2,'Зал 1','IMAX',180),(5,2,'Зал 2','3D',120),(6,2,'Зал 3','VIP',40),(7,3,'Зал 1','IMAX',180),(8,3,'Зал 2','3D',120),(9,3,'Зал 3','VIP',40),(10,4,'Зал 1','IMAX',180),(11,4,'Зал 2','3D',120),(12,4,'Зал 3','VIP',40),(13,5,'Зал 1','IMAX',180),(14,5,'Зал 2','3D',120),(15,5,'Зал 3','VIP',40);

INSERT INTO ticket_types VALUES (1,'Взрослый',2500,'Стандарт'),(2,'Детский',1500,'До 12 лет'),(3,'Студенческий',1800,'По студенческому'),(4,'VIP',4500,'VIP места'),(5,'Пенсионный',1700,'Пенсионерам');

INSERT INTO discounts VALUES (1,'STUDENT10','Скидка 10%',10,'2025-01-01','2026-12-31',TRUE),(2,'WEEKEND15','Скидка 15%',15,'2025-01-01','2026-12-31',TRUE),(3,'FAMILY20','Скидка 20%',20,'2025-01-01','2026-12-31',TRUE),(4,'VIP25','Скидка 25%',25,'2025-01-01','2026-12-31',TRUE),(5,'NEWYEAR30','Скидка 30%',30,'2025-01-01','2026-12-31',TRUE),(6,'KIDS50','Скидка 50%',50,'2025-01-01','2026-12-31',TRUE),(7,'PROMO5','Скидка 5%',5,'2025-01-01','2026-12-31',TRUE),(8,'BIRTHDAY20','Скидка 20%',20,'2025-01-01','2026-12-31',TRUE),(9,'COUPLE15','Скидка 15%',15,'2025-01-01','2026-12-31',TRUE),(10,'MORNING20','Скидка 20%',20,'2025-01-01','2026-12-31',TRUE),(11,'BLACKFRIDAY25','Скидка 25%',25,'2025-01-01','2026-12-31',TRUE),(12,'LOYAL10','Скидка 10%',10,'2025-01-01','2026-12-31',TRUE);

-- Места: 15 залов x 40 мест = 600 (генерируем автоматически)
WITH RECURSIVE nums(n) AS (SELECT 1 UNION ALL SELECT n+1 FROM nums WHERE n < 40)
INSERT INTO seats (hall_id, row_label, seat_number, seat_type)
SELECT h.hall_id, CHAR(64 + CEIL(n.n/10)), ((n.n-1) % 10)+1, 'Standard'
FROM halls h CROSS JOIN nums n;

-- Клиенты: 180 (генерируем)
WITH RECURSIVE nums(n) AS (SELECT 1 UNION ALL SELECT n+1 FROM nums WHERE n < 180)
INSERT INTO customers (first_name, last_name, phone, email, birth_date, city, loyalty_points, registered_at)
SELECT ELT(1+MOD(n,10),'Адиль','Айсулу','Данияр','Аружан','Тимур','Алия','Санжар','Меруерт','Ерлан','Айдана'),
ELT(1+MOD(n,10),'Ахметов','Омарова','Ким','Султанов','Иванов','Касымова','Жумабеков','Алиева','Нургалиев','Петров'),
CONCAT('+7707',100000+n), CONCAT('user',n,'@mail.kz'), '2000-01-15',
ELT(1+MOD(n,8),'Алматы','Астана','Шымкент','Караганда','Актобе','Тараз','Павлодар','Усть-Каменогорск'),
MOD(n*37,1200), '2025-06-01' FROM nums n;

-- Сотрудники: 30
WITH RECURSIVE nums(n) AS (SELECT 1 UNION ALL SELECT n+1 FROM nums WHERE n < 30)
INSERT INTO employees (cinema_id, first_name, last_name, position, phone, salary, hire_date)
SELECT 1+MOD(n,5), 'Сотрудник', CONCAT('Фамилия',n), ELT(1+MOD(n,5),'Кассир','Администратор','Менеджер','Техник','Уборщик'), CONCAT('+7708',200000+n), 200000+MOD(n*10000,200000), '2023-01-01' FROM nums n;

-- Сеансы: 120
WITH RECURSIVE nums(n) AS (SELECT 1 UNION ALL SELECT n+1 FROM nums WHERE n < 120)
INSERT INTO sessions (movie_id, hall_id, start_time, end_time, price_multiplier, status)
SELECT 1+MOD(n,12), 1+MOD(n,15), DATE_ADD('2026-01-01', INTERVAL MOD(n,90) DAY) + INTERVAL (10+MOD(n,12)) HOUR, DATE_ADD('2026-01-01', INTERVAL MOD(n,90) DAY) + INTERVAL (12+MOD(n,12)) HOUR, 1.00, 'Запланирован' FROM nums n;

-- Брони: 650
WITH RECURSIVE nums(n) AS (SELECT 1 UNION ALL SELECT n+1 FROM nums WHERE n < 650)
INSERT INTO bookings (customer_id, session_id, booking_date, status, discount_id, total_amount)
SELECT 1+MOD(n,180), 1+MOD(n,120), '2026-02-01 12:00:00', 'Подтвержден', NULL, 2500+MOD(n*100,2500) FROM nums n;

-- Билеты: 650 (по 1 на бронь, для простоты проверки)
WITH RECURSIVE nums(n) AS (SELECT 1 UNION ALL SELECT n+1 FROM nums WHERE n < 650)
INSERT INTO tickets (booking_id, seat_id, type_id, price, qr_code, status)
SELECT n, 1+MOD(n,600), 1+MOD(n,5), 2500, CONCAT('QR-',n), 'Активен' FROM nums n;

-- Платежи: 620
WITH RECURSIVE nums(n) AS (SELECT 1 UNION ALL SELECT n+1 FROM nums WHERE n < 620)
INSERT INTO payments (booking_id, method, amount, paid_at, status)
SELECT n, ELT(1+MOD(n,4),'Kaspi','Карта','Наличные','QR'), 2500+MOD(n*100,2500), '2026-02-01 12:00:00', 'Оплачен' FROM nums n;
