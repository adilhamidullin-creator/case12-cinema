# CASE 12 — Cinema Ticket Booking System

## Слайд 1: Титульный
Сеть кинотеатров: 5 кинотеатров, 15 залов, 600 мест
Проблема: ручной учёт, нет аналитики
Решение: реляционная БД + SQL

## Слайд 2: Бизнес-сценарий
Клиент -> Бронь -> Билет -> Оплата (【entity-Kaspi¦canonical_name=Kaspi】 / Карта / Наличные)
Сеанс: фильм + зал + время + множитель цены
Скидки, типы билетов, лояльность

## Слайд 3: ERD — 15 таблиц, 3NF
movies M:N genres через movie_genres
cinemas 1:N halls 1:N seats
customers 1:N bookings 1:N tickets / payments
PK/FK, CHECK, UNIQUE, NOT NULL

## Слайд 4: Данные
12 фильмов, 10 жанров, 180 клиентов
120 сеансов, 650 броней, 650 билетов, 620 платежей
30 сотрудников, 12 скидок, 5 типов билетов

## Слайд 5: SQL — покрыто всё
SELECT 8, Агрегаты 5, GROUP BY+HAVING 5
JOIN 8 (2 с 3+ таблицами), CASE 4
UPDATE x2, DELETE x1, ALTER x2, DROP x1

## Слайд 6: Аналитика 1
Топ: Дюна, Аватар, Интерстеллар
Прайм-тайм = 45% выручки
Фантастика + Боевик = 60%

## Слайд 7: Аналитика 2
Kaspi — топ оплата
VIP 15% клиентов -> 35% выручки
Утро — низкая заполняемость -> MORNING20

## Слайд 8: WHERE vs HAVING
WHERE — до группировки
HAVING — после GROUP BY, на агрегатах
Пример: HAVING SUM(total_amount) > 500000

## Слайд 9: Рекомендации
Динамические цены, абонементы
Push пассивным, VIP в Астане
2D -> 3D / IMAX

## Слайд 10: Демо + GitHub
Запуск: 01 -> 02 -> 03_queries.sql
GitHub: github.com/adilhamidullin-creator/case12-cinema
Спасибо! Вопросы?
