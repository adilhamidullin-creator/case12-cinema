-- CASE 12: CINEMA TICKET BOOKING SYSTEM
CREATE DATABASE IF NOT EXISTS cinema_booking;
USE cinema_booking;

CREATE TABLE genres (
  genre_id INT PRIMARY KEY AUTO_INCREMENT,
  name VARCHAR(50) NOT NULL UNIQUE,
  description VARCHAR(255)
);

CREATE TABLE movies (
  movie_id INT PRIMARY KEY AUTO_INCREMENT,
  title VARCHAR(150) NOT NULL,
  original_title VARCHAR(150),
  duration_min INT NOT NULL CHECK (duration_min BETWEEN 30 AND 300),
  release_date DATE NOT NULL,
  rating VARCHAR(10) NOT NULL DEFAULT '12+' CHECK (rating IN ('0+','6+','12+','16+','18+')),
  language VARCHAR(30) NOT NULL DEFAULT 'Қазақша',
  country VARCHAR(50),
  director VARCHAR(100),
  imdb_rating DECIMAL(3,1) CHECK (imdb_rating BETWEEN 0 AND 10),
  is_active BOOLEAN NOT NULL DEFAULT TRUE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE movie_genres (
  movie_id INT NOT NULL,
  genre_id INT NOT NULL,
  PRIMARY KEY (movie_id, genre_id),
  FOREIGN KEY (movie_id) REFERENCES movies(movie_id) ON DELETE CASCADE,
  FOREIGN KEY (genre_id) REFERENCES genres(genre_id) ON DELETE CASCADE
);

CREATE TABLE cinemas (
  cinema_id INT PRIMARY KEY AUTO_INCREMENT,
  name VARCHAR(100) NOT NULL,
  city VARCHAR(50) NOT NULL,
  address VARCHAR(200) NOT NULL,
  phone VARCHAR(20) UNIQUE,
  email VARCHAR(100) UNIQUE,
  opened_year INT CHECK (opened_year BETWEEN 1950 AND 2026)
);

CREATE TABLE halls (
  hall_id INT PRIMARY KEY AUTO_INCREMENT,
  cinema_id INT NOT NULL,
  name VARCHAR(50) NOT NULL,
  hall_type VARCHAR(20) NOT NULL DEFAULT '2D' CHECK (hall_type IN ('2D','3D','IMAX','VIP','4DX')),
  total_seats INT NOT NULL CHECK (total_seats > 0),
  FOREIGN KEY (cinema_id) REFERENCES cinemas(cinema_id) ON DELETE CASCADE,
  UNIQUE (cinema_id, name)
);

CREATE TABLE seats (
  seat_id INT PRIMARY KEY AUTO_INCREMENT,
  hall_id INT NOT NULL,
  row_label CHAR(1) NOT NULL,
  seat_number INT NOT NULL CHECK (seat_number BETWEEN 1 AND 30),
  seat_type VARCHAR(20) NOT NULL DEFAULT 'Standard' CHECK (seat_type IN ('Standard','VIP','Couple','Disabled')),
  is_active BOOLEAN NOT NULL DEFAULT TRUE,
  FOREIGN KEY (hall_id) REFERENCES halls(hall_id) ON DELETE CASCADE,
  UNIQUE (hall_id, row_label, seat_number)
);

CREATE TABLE customers (
  customer_id INT PRIMARY KEY AUTO_INCREMENT,
  first_name VARCHAR(50) NOT NULL,
  last_name VARCHAR(50) NOT NULL,
  phone VARCHAR(20) UNIQUE NOT NULL,
  email VARCHAR(100) UNIQUE,
  birth_date DATE,
  city VARCHAR(50) DEFAULT 'Алматы',
  loyalty_points INT NOT NULL DEFAULT 0 CHECK (loyalty_points >= 0),
  registered_at DATE NOT NULL DEFAULT (CURRENT_DATE)
);

CREATE TABLE employees (
  employee_id INT PRIMARY KEY AUTO_INCREMENT,
  cinema_id INT NOT NULL,
  first_name VARCHAR(50) NOT NULL,
  last_name VARCHAR(50) NOT NULL,
  position VARCHAR(50) NOT NULL CHECK (position IN ('Кассир','Администратор','Менеджер','Техник','Уборщик')),
  phone VARCHAR(20) UNIQUE,
  salary DECIMAL(10,2) CHECK (salary > 0),
  hire_date DATE NOT NULL,
  FOREIGN KEY (cinema_id) REFERENCES cinemas(cinema_id)
);

CREATE TABLE discounts (
  discount_id INT PRIMARY KEY AUTO_INCREMENT,
  code VARCHAR(20) NOT NULL UNIQUE,
  description VARCHAR(100),
  percent DECIMAL(5,2) NOT NULL CHECK (percent BETWEEN 0 AND 50),
  valid_from DATE NOT NULL,
  valid_to DATE NOT NULL,
  is_active BOOLEAN NOT NULL DEFAULT TRUE,
  CHECK (valid_to >= valid_from)
);

CREATE TABLE ticket_types (
  type_id INT PRIMARY KEY AUTO_INCREMENT,
  name VARCHAR(30) NOT NULL UNIQUE,
  base_price DECIMAL(10,2) NOT NULL CHECK (base_price > 0),
  description VARCHAR(100)
);

CREATE TABLE sessions (
  session_id INT PRIMARY KEY AUTO_INCREMENT,
  movie_id INT NOT NULL,
  hall_id INT NOT NULL,
  start_time DATETIME NOT NULL,
  end_time DATETIME NOT NULL,
  price_multiplier DECIMAL(3,2) NOT NULL DEFAULT 1.00 CHECK (price_multiplier BETWEEN 0.5 AND 2.5),
  status VARCHAR(20) NOT NULL DEFAULT 'Запланирован' CHECK (status IN ('Запланирован','Идет','Завершен','Отменен')),
  FOREIGN KEY (movie_id) REFERENCES movies(movie_id),
  FOREIGN KEY (hall_id) REFERENCES halls(hall_id),
  CHECK (end_time > start_time)
);

CREATE TABLE bookings (
  booking_id INT PRIMARY KEY AUTO_INCREMENT,
  customer_id INT NOT NULL,
  session_id INT NOT NULL,
  booking_date DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  status VARCHAR(20) NOT NULL DEFAULT 'Подтвержден' CHECK (status IN ('Подтвержден','Отменен','Ожидание')),
  discount_id INT,
  total_amount DECIMAL(10,2) NOT NULL CHECK (total_amount >= 0),
  FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
  FOREIGN KEY (session_id) REFERENCES sessions(session_id),
  FOREIGN KEY (discount_id) REFERENCES discounts(discount_id)
);

CREATE TABLE tickets (
  ticket_id INT PRIMARY KEY AUTO_INCREMENT,
  booking_id INT NOT NULL,
  seat_id INT NOT NULL,
  type_id INT NOT NULL,
  price DECIMAL(10,2) NOT NULL CHECK (price > 0),
  qr_code VARCHAR(50) UNIQUE NOT NULL,
  status VARCHAR(20) NOT NULL DEFAULT 'Активен' CHECK (status IN ('Активен','Использован','Возвращен')),
  FOREIGN KEY (booking_id) REFERENCES bookings(booking_id) ON DELETE CASCADE,
  FOREIGN KEY (seat_id) REFERENCES seats(seat_id),
  FOREIGN KEY (type_id) REFERENCES ticket_types(type_id),
  UNIQUE (booking_id, seat_id)
);

CREATE TABLE payments (
  payment_id INT PRIMARY KEY AUTO_INCREMENT,
  booking_id INT NOT NULL UNIQUE,
  method VARCHAR(20) NOT NULL CHECK (method IN ('Kaspi','Карта','Наличные','QR')),
  amount DECIMAL(10,2) NOT NULL CHECK (amount >= 0),
  paid_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  status VARCHAR(20) NOT NULL DEFAULT 'Оплачен' CHECK (status IN ('Оплачен','Возврат','Ожидание')),
  FOREIGN KEY (booking_id) REFERENCES bookings(booking_id) ON DELETE CASCADE
);
