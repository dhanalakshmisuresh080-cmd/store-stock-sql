-- Create Products Table


CREATE TABLE Products (
product_id INT PRIMARY KEY,
product_name VARCHAR(100),
stock_quantity INT,
reorder_threshold INT,
status VARCHAR(20)
);


-- Insert Sample Product Records


INSERT INTO Products VALUES
(1, 'Rice', 5, 20, 'Active'),
(2, 'Sugar', 15, 10, 'Active'),
(3, 'Wheat', 3, 15, 'Active'),
(4, 'Oil', 25, 10, 'Active'),
(5, 'Milk', 2, 12, 'Active'),
(6, 'Soap', 8, 10, 'Inactive');


-- Display Active Products Below Reorder Threshold


SELECT
product_id,
product_name,
stock_quantity,
reorder_threshold
FROM Products
WHERE status = 'Active'
AND stock_quantity < reorder_threshold
ORDER BY stock_quantity ASC;


