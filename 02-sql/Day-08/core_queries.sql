USE paywave;
-- Query1 - WHERE (=)
SELECT * FROM transactions
WHERE status = 'SUCCESS';
-- Query 2 – WHERE (BETWEEN)
SELECT * FROM transactions
WHERE amount BETWEEN 500 AND 2000;
-- Query 3 – WHERE (IN)
SELECT * FROM transactions
WHERE status IN ('SUCCESS', 'FAILED', 'PENDING');
-- Query 4 – WHERE (LIKE)
SELECT * FROM users
WHERE user_name LIKE 'A%';
-- Query 5 – WHERE (IS NULL)
SELECT * FROM transactions
WHERE merchant_id IS NULL;
-- Query 6 – ORDER BY + LIMIT
SELECT * FROM transactions
ORDER BY amount DESC
LIMIT 10;
-- Query 7 – ORDER BY + LIMIT
SELECT * FROM transactions
ORDER BY amount ASC
LIMIT 10;
-- Query 8 – DISTINCT
SELECT DISTINCT category FROM merchants;

SELECT DISTINCT bank_partner FROM users;
-- Query 9 – CASE WHEN
SELECT *, CASE
    WHEN amount < 500 THEN 'Small'
    WHEN amount BETWEEN 500 AND 2000 THEN 'Medium'
    ELSE 'Large'
END AS ticket_size
FROM transactions;
-- Query 10 – Date Function
SELECT * FROM transactions
WHERE MONTH(txn_time) = 1
AND YEAR(txn_time) = 2026;


