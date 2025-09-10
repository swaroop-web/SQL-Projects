-- Customers
CREATE TABLE Customers (
    customer_id INT PRIMARY KEY,
    name VARCHAR(50),
    phone VARCHAR(15),
    address VARCHAR(100)
);

-- Restaurants
CREATE TABLE Restaurants (
    restaurant_id INT PRIMARY KEY,
    name VARCHAR(50),
    location VARCHAR(50)
);

-- Menu
CREATE TABLE Menu (
    menu_id INT PRIMARY KEY,
    restaurant_id INT,
    item_name VARCHAR(50),
    price DECIMAL(6,2),
    FOREIGN KEY (restaurant_id) REFERENCES Restaurants(restaurant_id)
);

-- Orders
CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    restaurant_id INT,
    order_date DATE,
    total_amount DECIMAL(8,2),
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id),
    FOREIGN KEY (restaurant_id) REFERENCES Restaurants(restaurant_id)
);

-- Delivery Boys
CREATE TABLE Delivery_Boys (
    delivery_id INT PRIMARY KEY,
    name VARCHAR(50),
    phone VARCHAR(15)
);

-- Payments
CREATE TABLE Payments (
    payment_id INT PRIMARY KEY,
    order_id INT,
    payment_method VARCHAR(20),
    amount DECIMAL(8,2),
    FOREIGN KEY (order_id) REFERENCES Orders(order_id)
);

--SAMPLE DATA
-- Customers
INSERT INTO Customers VALUES
(1, 'Ravi Kumar', '9876543210', 'Hyderabad'),
(2, 'Priya Sharma', '8765432109', 'Vizag'),
(3, 'Arjun Reddy', '7654321098', 'Vijayawada');

-- Restaurants
INSERT INTO Restaurants VALUES
(1, 'Foodie Hub', 'Hyderabad'),
(2, 'Spice Nation', 'Vizag'),
(3, 'Tandoori Tales', 'Vijayawada');

-- Menu
INSERT INTO Menu VALUES
(1, 1, 'Chicken Biryani', 250),
(2, 1, 'Paneer Butter Masala', 200),
(3, 2, 'Veg Pizza', 300),
(4, 2, 'Burger Combo', 180),
(5, 3, 'Mutton Curry', 350);

-- Orders
INSERT INTO Orders VALUES
(1, 1, 1, '2025-09-01', 450),
(2, 2, 2, '2025-09-03', 300),
(3, 3, 3, '2025-09-05', 700),
(4, 1, 2, '2025-09-07', 480);

-- Delivery Boys
INSERT INTO Delivery_Boys VALUES
(1, 'Kiran', '9999988888'),
(2, 'Vikram', '8888877777');

-- Payments
INSERT INTO Payments VALUES
(1, 1, 'UPI', 450),
(2, 2, 'Cash', 300),
(3, 3, 'Credit Card', 700),
(4, 4, 'UPI', 480);


--QUERIES  

-- 1. Top 5 most ordered dishes
SELECT m.item_name, COUNT(*) AS order_count
FROM Menu m
JOIN Orders o ON m.restaurant_id = o.restaurant_id
GROUP BY m.item_name
ORDER BY order_count DESC
LIMIT 5;

-- 2. Total revenue per restaurant
SELECT r.name, SUM(o.total_amount) AS revenue
FROM Restaurants r
JOIN Orders o ON r.restaurant_id = o.restaurant_id
GROUP BY r.name;

-- 3. Customers who spent more than 5000
SELECT c.name, SUM(o.total_amount) AS total_spent
FROM Customers c
JOIN Orders o ON c.customer_id = o.customer_id
GROUP BY c.name
HAVING SUM(o.total_amount) > 5000;
