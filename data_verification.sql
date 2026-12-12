USE movie_rental_dw;

SHOW TABLES;

SELECT *
FROM fact_staff_performance
LIMIT 10;

SELECT
    COUNT(*) AS total_records,
    SUM(rental_count) AS total_rentals,
    SUM(payment_count) AS total_payments,
    SUM(total_revenue) AS total_revenue
FROM fact_staff_performance;

-- Verify all foreign key relationships

SELECT
    TABLE_NAME AS fact_table,
    COLUMN_NAME AS foreign_key,
    REFERENCED_TABLE_NAME AS referenced_table,
    REFERENCED_COLUMN_NAME AS referenced_key
FROM information_schema.KEY_COLUMN_USAGE
WHERE TABLE_SCHEMA = 'movie_rental_dw'
    AND REFERENCED_TABLE_NAME IS NOT NULL
ORDER BY TABLE_NAME, COLUMN_NAME;