CREATE DATABASE IF NOT EXISTS movie_rental_dw;

USE movie_rental_dw;

SELECT DATABASE();

USE movie_rental_dw;

CREATE TABLE dim_customer (
    customer_key INT AUTO_INCREMENT PRIMARY KEY,
    customer_id SMALLINT UNSIGNED NOT NULL,
    first_name VARCHAR(45),
    last_name VARCHAR(45),
    full_name VARCHAR(100),
    email VARCHAR(100),
    city VARCHAR(50),
    country VARCHAR(50),
    active BOOLEAN
);

SHOW TABLES FROM movie_rental_dw;
DESCRIBE movie_rental_dw.dim_customer;

USE movie_rental_dw;

CREATE TABLE IF NOT EXISTS dim_film (
    film_key INT AUTO_INCREMENT PRIMARY KEY,
    film_id SMALLINT UNSIGNED NOT NULL,
    title VARCHAR(128),
    description TEXT,
    release_year YEAR,
    language VARCHAR(20),
    rental_duration TINYINT UNSIGNED,
    rental_rate DECIMAL(4,2),
    length SMALLINT UNSIGNED,
    rating VARCHAR(10)
);
DESCRIBE movie_rental_dw.dim_film;

USE movie_rental_dw;

CREATE TABLE IF NOT EXISTS dim_date (
    date_key INT PRIMARY KEY,
    full_date DATE NOT NULL,
    day_number TINYINT UNSIGNED,
    month_number TINYINT UNSIGNED,
    month_name VARCHAR(20),
    quarter_number TINYINT UNSIGNED,
    year_number SMALLINT UNSIGNED,
    day_of_week VARCHAR(20)
);

DESCRIBE movie_rental_dw.dim_date;

USE movie_rental_dw;

CREATE TABLE IF NOT EXISTS dim_store (
    store_key INT AUTO_INCREMENT PRIMARY KEY,
    store_id TINYINT UNSIGNED NOT NULL,
    address VARCHAR(50),
    district VARCHAR(20),
    city VARCHAR(50),
    country VARCHAR(50),
    postal_code VARCHAR(10)
);

DESCRIBE movie_rental_dw.dim_store;

USE movie_rental_dw;

CREATE TABLE IF NOT EXISTS dim_staff (
    staff_key INT AUTO_INCREMENT PRIMARY KEY,
    staff_id TINYINT UNSIGNED NOT NULL,
    first_name VARCHAR(45),
    last_name VARCHAR(45),
    full_name VARCHAR(100),
    email VARCHAR(50),
    store_id TINYINT UNSIGNED,
    active BOOLEAN
);

DESCRIBE movie_rental_dw.dim_staff;

USE movie_rental_dw;

CREATE TABLE IF NOT EXISTS fact_rental (
    rental_key INT AUTO_INCREMENT PRIMARY KEY,
    rental_id INT NOT NULL UNIQUE,

    customer_key INT NOT NULL,
    film_key INT NOT NULL,
    store_key INT NOT NULL,
    staff_key INT NOT NULL,
    rental_date_key INT NOT NULL,
    return_date_key INT,

    rental_count INT NOT NULL DEFAULT 1,
    rental_duration_days DECIMAL(10,2),
    late_return_flag BOOLEAN,

    FOREIGN KEY (customer_key)
        REFERENCES dim_customer(customer_key),

    FOREIGN KEY (film_key)
        REFERENCES dim_film(film_key),

    FOREIGN KEY (store_key)
        REFERENCES dim_store(store_key),

    FOREIGN KEY (staff_key)
        REFERENCES dim_staff(staff_key),

    FOREIGN KEY (rental_date_key)
        REFERENCES dim_date(date_key),

    FOREIGN KEY (return_date_key)
        REFERENCES dim_date(date_key)
);

DESCRIBE movie_rental_dw.fact_rental;

USE movie_rental_dw;

CREATE TABLE IF NOT EXISTS fact_payment (
    payment_key INT AUTO_INCREMENT PRIMARY KEY,
    payment_id SMALLINT UNSIGNED NOT NULL UNIQUE,

    rental_key INT,
    customer_key INT NOT NULL,
    staff_key INT NOT NULL,
    store_key INT NOT NULL,
    film_key INT,
    payment_date_key INT NOT NULL,

    payment_amount DECIMAL(10,2) NOT NULL,
    payment_count INT NOT NULL DEFAULT 1,

    FOREIGN KEY (rental_key)
        REFERENCES fact_rental(rental_key),

    FOREIGN KEY (customer_key)
        REFERENCES dim_customer(customer_key),

    FOREIGN KEY (staff_key)
        REFERENCES dim_staff(staff_key),

    FOREIGN KEY (store_key)
        REFERENCES dim_store(store_key),

    FOREIGN KEY (film_key)
        REFERENCES dim_film(film_key),

    FOREIGN KEY (payment_date_key)
        REFERENCES dim_date(date_key)
);

DESCRIBE movie_rental_dw.fact_payment;


USE movie_rental_dw;

CREATE TABLE IF NOT EXISTS fact_staff_performance (
    staff_performance_key INT AUTO_INCREMENT PRIMARY KEY,

    staff_key INT NOT NULL,
    store_key INT NOT NULL,
    activity_date_key INT NOT NULL,

    rental_count INT NOT NULL DEFAULT 0,
    payment_count INT NOT NULL DEFAULT 0,
    total_revenue DECIMAL(12,2) NOT NULL DEFAULT 0.00,

    UNIQUE KEY unique_staff_activity (
        staff_key,
        store_key,
        activity_date_key
    ),

    FOREIGN KEY (staff_key)
        REFERENCES dim_staff(staff_key),

    FOREIGN KEY (store_key)
        REFERENCES dim_store(store_key),

    FOREIGN KEY (activity_date_key)
        REFERENCES dim_date(date_key)
);

DESCRIBE movie_rental_dw.fact_staff_performance;

