CREATE TABLE products (
    id INT PRIMARY KEY,
    name VARCHAR(255),
    category VARCHAR(255),
    price_in_Rs DECIMAL(10, 2)
);
INSERT INTO products (id, name, category, price_in_Rs) VALUES
(1, 'Laptop', 'Electronics', 999.99),
(2, 'Smartphone', 'Electronics', 499.99),
(3, 'Headphones', 'Electronics', 199.99),
(4, 'Coffee Maker', 'Home Appliances', 89.99),
(5, 'Blender', 'Home Appliances', 129.99),
(6, 'Air Fryer', 'Home Appliances', 149.99),
(7, 'Desk Chair', 'Furniture', 199.99),
(8, 'Dining Table', 'Furniture', 899.99),
(9, 'Sofa', 'Furniture', 1299.99);

SELECT
    category,
    COUNT(*) AS product_count,
    AVG(price_in_Rs) AS average_price
FROM
    products
GROUP BY
    category
ORDER BY
    average_price DESC;
SELECT
    name,
    price_in_Rs
FROM
    products
WHERE
    price_in_Rs > 200
ORDER BY
    price_in_Rs ASC;
SELECT
    name,
    price_in_Rs
FROM
    products
WHERE
    category = 'Electronics'
ORDER BY
    price_in_Rs DESC;
SELECT
    name,
    price_in_Rs
FROM
    products
WHERE category = 'Home Appliances' AND price_in_Rs < 150