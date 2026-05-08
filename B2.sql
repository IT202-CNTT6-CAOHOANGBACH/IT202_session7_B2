SELECT SUM(total_spent) AS total_revenue_from_vip
FROM (
    SELECT student_id, SUM(amount) AS total_spent
    FROM payments
    GROUP BY student_id
    HAVING SUM(amount) > 10000000
) AS vip_students;