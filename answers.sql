-- Show total payment amount for each payment date
SELECT 
    payment_date,              -- the date of payment
    SUM(amount) AS total_paid  -- sum of payments made on that date
FROM payments
GROUP BY payment_date          -- group by each payment date
ORDER BY payment_date DESC     -- sort by date in descending order (latest first)
LIMIT 5;                       -- show only the top 5 latest dates


-- Find the average credit limit of each customer
SELECT 
    customerName,                   -- customer's name
    country,                        -- customer's country
    AVG(creditLimit) AS avg_credit  -- average credit limit
FROM customers
GROUP BY customerName, country;     -- group by both name and country


-- Find the total price of products ordered
SELECT 
    productCode,                                     -- product identifier
    quantityOrdered,                                 -- number of units ordered
    (quantityOrdered * priceEach) AS total_price     -- total price = qty × unit price
FROM orderdetails
GROUP BY productCode, quantityOrdered, priceEach;    -- group by product, qty, and unit price


-- Find the highest payment amount for each check number
SELECT 
    checkNumber,                     -- the check identifier
    MAX(amount) AS highest_amount    -- maximum payment linked to that check
FROM payments
GROUP BY checkNumber;                -- group results by check number
