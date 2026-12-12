USE movie_rental_dw;

-- Data Quality Check 1: Record Counts

SELECT 'dim_customer' AS table_name,
       COUNT(*) AS total_records
FROM dim_customer

UNION ALL

SELECT 'dim_film', COUNT(*)
FROM dim_film

UNION ALL

SELECT 'dim_date', COUNT(*)
FROM dim_date

UNION ALL

SELECT 'dim_store', COUNT(*)
FROM dim_store

UNION ALL

SELECT 'dim_staff', COUNT(*)
FROM dim_staff

UNION ALL

SELECT 'fact_rental', COUNT(*)
FROM fact_rental

UNION ALL

SELECT 'fact_payment', COUNT(*)
FROM fact_payment

UNION ALL

SELECT 'fact_staff_performance', COUNT(*)
FROM fact_staff_performance;

-- Data Quality Check 2: Duplicate Records

SELECT 'dim_customer' AS table_name,
       COUNT(*) - COUNT(DISTINCT customer_id)
       AS duplicate_records
FROM dim_customer

UNION ALL

SELECT 'dim_film',
       COUNT(*) - COUNT(DISTINCT film_id)
FROM dim_film

UNION ALL

SELECT 'dim_date',
       COUNT(*) - COUNT(DISTINCT full_date)
FROM dim_date

UNION ALL

SELECT 'dim_store',
       COUNT(*) - COUNT(DISTINCT store_id)
FROM dim_store

UNION ALL

SELECT 'dim_staff',
       COUNT(*) - COUNT(DISTINCT staff_id)
FROM dim_staff

UNION ALL

SELECT 'fact_rental',
       COUNT(*) - COUNT(DISTINCT rental_id)
FROM fact_rental

UNION ALL

SELECT 'fact_payment',
       COUNT(*) - COUNT(DISTINCT payment_id)
FROM fact_payment

UNION ALL

SELECT 'fact_staff_performance',
       COUNT(*) - COUNT(DISTINCT
           staff_key,
           store_key,
           activity_date_key)
FROM fact_staff_performance;

-- Data Quality Check 3: Referential Integrity

SELECT 'fact_rental' AS table_name,
       COUNT(*) AS orphan_records
FROM fact_rental r
LEFT JOIN dim_customer c
    ON r.customer_key = c.customer_key
LEFT JOIN dim_film f
    ON r.film_key = f.film_key
LEFT JOIN dim_store st
    ON r.store_key = st.store_key
LEFT JOIN dim_staff s
    ON r.staff_key = s.staff_key
LEFT JOIN dim_date rd
    ON r.rental_date_key = rd.date_key
LEFT JOIN dim_date rt
    ON r.return_date_key = rt.date_key
WHERE c.customer_key IS NULL
   OR f.film_key IS NULL
   OR st.store_key IS NULL
   OR s.staff_key IS NULL
   OR rd.date_key IS NULL
   OR (r.return_date_key IS NOT NULL
       AND rt.date_key IS NULL)

UNION ALL

SELECT 'fact_payment', COUNT(*)
FROM fact_payment p
LEFT JOIN dim_customer c
    ON p.customer_key = c.customer_key
LEFT JOIN dim_film f
    ON p.film_key = f.film_key
LEFT JOIN dim_store st
    ON p.store_key = st.store_key
LEFT JOIN dim_staff s
    ON p.staff_key = s.staff_key
LEFT JOIN dim_date d
    ON p.payment_date_key = d.date_key
LEFT JOIN fact_rental r
    ON p.rental_key = r.rental_key
WHERE c.customer_key IS NULL
   OR st.store_key IS NULL
   OR s.staff_key IS NULL
   OR d.date_key IS NULL
   OR (p.film_key IS NOT NULL
       AND f.film_key IS NULL)
   OR (p.rental_key IS NOT NULL
       AND r.rental_key IS NULL)

UNION ALL

SELECT 'fact_staff_performance', COUNT(*)
FROM fact_staff_performance p
LEFT JOIN dim_staff s
    ON p.staff_key = s.staff_key
LEFT JOIN dim_store st
    ON p.store_key = st.store_key
LEFT JOIN dim_date d
    ON p.activity_date_key = d.date_key
WHERE s.staff_key IS NULL
   OR st.store_key IS NULL
   OR d.date_key IS NULL;
   
   -- Data Quality Check 4: Data Consistency

SELECT
    'Rental Count' AS measure,
    (SELECT COUNT(*) FROM sakila.rental)
        AS source_value,
    (SELECT SUM(rental_count) FROM fact_rental)
        AS dw_value,
    (SELECT SUM(rental_count) FROM fact_staff_performance)
        AS aggregated_value

UNION ALL

SELECT
    'Payment Count',
    (SELECT COUNT(*) FROM sakila.payment),
    (SELECT SUM(payment_count) FROM fact_payment),
    (SELECT SUM(payment_count) FROM fact_staff_performance)

UNION ALL

SELECT
    'Total Revenue',
    (SELECT SUM(amount) FROM sakila.payment),
    (SELECT SUM(payment_amount) FROM fact_payment),
    (SELECT SUM(total_revenue) FROM fact_staff_performance);
    
    -- Data Quality Check 5: Accuracy and Validity

SELECT 'Invalid rental count' AS quality_check,
       COUNT(*) AS invalid_records
FROM fact_rental
WHERE rental_count <> 1

UNION ALL

SELECT 'Negative rental duration', COUNT(*)
FROM fact_rental
WHERE rental_duration_days < 0

UNION ALL

SELECT 'Invalid return date', COUNT(*)
FROM fact_rental
WHERE return_date_key < rental_date_key

UNION ALL

SELECT 'Negative payment amount', COUNT(*)
FROM fact_payment
WHERE payment_amount < 0

UNION ALL

SELECT 'Invalid payment count', COUNT(*)
FROM fact_payment
WHERE payment_count <> 1

UNION ALL

SELECT 'Invalid staff performance measures', COUNT(*)
FROM fact_staff_performance
WHERE rental_count < 0
   OR payment_count < 0
   OR total_revenue < 0

UNION ALL

SELECT 'Payment amount mismatch', COUNT(*)
FROM fact_payment p
LEFT JOIN sakila.payment sp
    ON p.payment_id = sp.payment_id
WHERE sp.payment_id IS NULL
   OR p.payment_amount <> sp.amount;