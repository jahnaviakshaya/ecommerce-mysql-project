USE ecommerce_db;

-- ============================================
-- USERS
-- ============================================

INSERT INTO users
(first_name, last_name, email, password_hash, phone)
VALUES
('Rahul', 'Kumar', 'rahul@example.com', 'hashed_password_1', '9876543210'),
('Priya', 'Sharma', 'priya@example.com', 'hashed_password_2', '9876543211'),
('Arjun', 'Reddy', 'arjun@example.com', 'hashed_password_3', '9876543212');


-- ============================================
-- CATEGORIES
-- ============================================

INSERT INTO categories
(category_name, description)
VALUES
('Electronics', 'Phones, laptops, headphones and other electronic devices'),
('Clothing', 'Men and women clothing'),
('Books', 'Books across different genres'),
('Home & Kitchen', 'Products for home and kitchen');


-- ============================================
-- PRODUCTS
-- ============================================

INSERT INTO products
(product_name, description, price, stock_quantity, category_id)
VALUES
('iPhone 15', 'Apple smartphone with advanced camera system', 59999.00, 25, 1),
('Samsung Galaxy S24', 'Samsung flagship Android smartphone', 74999.00, 18, 1),
('Sony WH-1000XM5', 'Wireless noise cancelling headphones', 29999.00, 30, 1),
('Men T-Shirt', 'Cotton round neck t-shirt', 799.00, 100, 2),
('Running Shoes', 'Lightweight running shoes', 2499.00, 50, 2),
('Atomic Habits', 'Book by James Clear', 599.00, 75, 3),
('The Alchemist', 'Novel by Paulo Coelho', 399.00, 60, 3),
('Non-Stick Pan', 'Kitchen frying pan', 1499.00, 40, 4);


-- ============================================
-- INVENTORY
-- ============================================

INSERT INTO inventory
(product_id, quantity, reorder_level)
VALUES
(1, 25, 10),
(2, 18, 10),
(3, 30, 10),
(4, 100, 20),
(5, 50, 15),
(6, 75, 20),
(7, 60, 20),
(8, 40, 10);


-- ============================================
-- SUPPLIERS
-- ============================================

INSERT INTO suppliers
(supplier_name, email, phone, address)
VALUES
('ABC Electronics', 'abc@example.com', '9000000001', 'Hyderabad'),
('Tech World', 'tech@example.com', '9000000002', 'Bengaluru'),
('Book Suppliers India', 'books@example.com', '9000000003', 'Delhi'),
('Home Supplies Co', 'home@example.com', '9000000004', 'Mumbai');


-- ============================================
-- PRODUCT SUPPLIERS
-- ============================================

INSERT INTO product_suppliers
(product_id, supplier_id, supplier_price, supply_quantity)
VALUES
(1, 1, 52000.00, 20),
(1, 2, 51500.00, 15),
(2, 1, 65000.00, 10),
(2, 2, 64000.00, 12),
(3, 1, 25000.00, 20),
(4, 4, 500.00, 100),
(5, 4, 1800.00, 50),
(6, 3, 400.00, 100),
(7, 3, 250.00, 80),
(8, 4, 1000.00, 40);


-- ============================================
-- ORDERS
-- ============================================

INSERT INTO orders
(user_id, status, total_amount)
VALUES
(1, 'Delivered', 60797.00),
(1, 'Pending', 29999.00),
(2, 'Shipped', 3098.00),
(3, 'Delivered', 998.00);


-- ============================================
-- ORDER ITEMS
-- ============================================

INSERT INTO order_items
(order_id, product_id, quantity, unit_price)
VALUES
(1, 1, 1, 59999.00),
(1, 7, 2, 399.00),

(2, 3, 1, 29999.00),

(3, 5, 1, 2499.00),
(3, 6, 1, 599.00),

(4, 6, 1, 599.00),
(4, 7, 1, 399.00);


-- ============================================
-- PAYMENTS
-- ============================================

INSERT INTO payments
(order_id, payment_method, payment_status, amount)
VALUES
(1, 'UPI', 'Completed', 60797.00),
(2, 'Credit Card', 'Pending', 29999.00),
(3, 'Debit Card', 'Completed', 3098.00),
(4, 'UPI', 'Completed', 998.00);


-- ============================================
-- REVIEWS
-- ============================================

INSERT INTO reviews
(user_id, product_id, rating, review_text)
VALUES
(1, 1, 5, 'Excellent phone with a great camera.'),
(2, 1, 4, 'Very good phone, but a little expensive.'),
(3, 1, 5, 'Amazing performance and battery life.'),

(1, 3, 5, 'The noise cancellation is excellent.'),
(2, 5, 4, 'Comfortable shoes and good for running.'),

(3, 6, 5, 'Very useful book. Highly recommended.'),
(1, 7, 4, 'Interesting story and easy to read.');


-- ============================================
-- TEST LOW STOCK
-- ============================================

UPDATE inventory
SET quantity = 5
WHERE product_id = 1;


-- ============================================
-- TEST OUT OF STOCK
-- ============================================

UPDATE inventory
SET quantity = 0
WHERE product_id = 8;