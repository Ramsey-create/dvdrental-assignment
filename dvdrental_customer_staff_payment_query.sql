SELECT
    c.customer_id AS id,
    c.first_name,
    c.last_name,
    p.amount,
    p.payment_date,
    s.staff_id,
    s.first_name AS staff_first_name,
    s.last_name AS staff_last_name
FROM customer c
INNER JOIN payment p
    ON c.customer_id = p.customer_id
INNER JOIN staff s
    ON p.staff_id = s.staff_id
ORDER BY c.customer_id, p.payment_date;
