USE northwind;

-- Q1: Display all customer details.
SELECT * FROM customers;

-- Q2: Find customers whose job title is Owner.
SELECT * FROM customers
WHERE job_title = 'Owner';

-- Q3: Display customers in alphabetical order.
SELECT * FROM customers
ORDER BY company ASC;

-- Q4: Find customers whose job title contains Manager.
SELECT * FROM customers
WHERE job_title LIKE '%Manager%';

-- Q5: Find all customers from Germany.
SELECT *
FROM customers
WHERE country_region = 'Germany';

-- Q6: Count the number of customers in each country.
SELECT country_region, COUNT(*) AS total_customers
FROM customers
GROUP BY country_region;

-- Q7: Count the total number of orders.
SELECT COUNT(*) AS total_orders
FROM orders;


-- Q8: Display all orders from newest to oldest.
SELECT *
FROM orders
ORDER BY order_date DESC;


-- Q9: Display customer names along with their order details.
SELECT customers.company, orders.id, orders.order_date
FROM customers
JOIN orders
ON customers.id = orders.customer_id;


-- Q10: Display employee names along with their orders.
SELECT employees.first_name, employees.company, orders.id
FROM employees
JOIN orders
ON employees.id = orders.employee_id;

-- Q11: Find products with a price greater than the average price.
SELECT *
FROM products
WHERE list_price > (
    SELECT AVG(list_price)
    FROM products
);


-- Q12: Find customers who have placed orders.
SELECT *
FROM customers
WHERE id IN (
    SELECT customer_id
    FROM orders
);


-- Q13: Find products that have never been ordered.
SELECT *
FROM products
WHERE id NOT IN (
    SELECT product_id
    FROM order_details
);


-- Q14: Calculate the total quantity sold for each product.
SELECT product_id, SUM(quantity) AS total_quantity
FROM order_details
GROUP BY product_id;


-- Q15: Count orders in each city.
SELECT ship_city, COUNT(*) AS total_orders
FROM orders
GROUP BY ship_city
ORDER BY total_orders DESC;
