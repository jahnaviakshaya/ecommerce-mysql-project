USE ecommerce_db;


-- ============================================
-- 1. SHOW ALL USERS
-- ============================================

SELECT *
FROM users;


-- ============================================
-- 2. SHOW ALL PRODUCTS
-- ============================================

SELECT *
FROM products;


-- ============================================
-- 3. PRODUCTS COSTING MORE THAN ₹2,000
-- ============================================

SELECT
    product_name,
    price
FROM products
WHERE price > 2000;


-- ============================================
-- 4. SHOW PRODUCTS WITH THEIR CATEGORIES
-- ============================================

SELECT
    p.product_id,
    p.product_name,
    p.price,
    c.category_name
FROM products p
JOIN categories c
    ON p.category_id = c.category_id;


-- ============================================
-- 5. SHOW ELECTRONICS PRODUCTS
-- ============================================

SELECT
    p.product_name,
    c.category_name
FROM products p
JOIN categories c
    ON p.category_id = c.category_id
WHERE c.category_name = 'Electronics';


-- ============================================
-- 6. SHOW CUSTOMER ORDERS
-- ============================================

SELECT
    o.order_id,
    CONCAT(u.first_name, ' ', u.last_name) AS customer_name,
    o.order_date,
    o.status,
    o.total_amount
FROM orders o
JOIN users u
    ON o.user_id = u.user_id;


-- ============================================
-- 7. SHOW COMPLETE ORDER DETAILS
-- ============================================

SELECT
    o.order_id,
    CONCAT(u.first_name, ' ', u.last_name) AS customer_name,
    p.product_name,
    oi.quantity,
    oi.unit_price
FROM orders o
JOIN users u
    ON o.user_id = u.user_id
JOIN order_items oi
    ON o.order_id = oi.order_id
JOIN products p
    ON oi.product_id = p.product_id;


-- ============================================
-- 8. SHOW ORDER PAYMENT DETAILS
-- ============================================

SELECT
    o.order_id,
    CONCAT(u.first_name, ' ', u.last_name) AS customer_name,
    o.status AS order_status,
    p.payment_method,
    p.payment_status,
    p.amount
FROM orders o
JOIN users u
    ON o.user_id = u.user_id
JOIN payments p
    ON o.order_id = p.order_id;


-- ============================================
-- 9. TOTAL REVENUE
-- ============================================

SELECT
    SUM(amount) AS total_revenue
FROM payments
WHERE payment_status = 'Completed';


-- ============================================
-- 10. HIGHEST-SPENDING CUSTOMERS
-- ============================================

SELECT
    CONCAT(u.first_name, ' ', u.last_name) AS customer_name,
    SUM(p.amount) AS total_spent
FROM users u
JOIN orders o
    ON u.user_id = o.user_id
JOIN payments p
    ON o.order_id = p.order_id
WHERE p.payment_status = 'Completed'
GROUP BY
    u.user_id,
    u.first_name,
    u.last_name
ORDER BY total_spent DESC;


-- ============================================
-- 11. BEST-SELLING PRODUCTS
-- ============================================

SELECT
    p.product_name,
    SUM(oi.quantity) AS units_sold
FROM order_items oi
JOIN products p
    ON oi.product_id = p.product_id
JOIN orders o
    ON oi.order_id = o.order_id
JOIN payments pay
    ON o.order_id = pay.order_id
WHERE pay.payment_status = 'Completed'
GROUP BY
    p.product_id,
    p.product_name
ORDER BY units_sold DESC;


-- ============================================
-- 12. LOW-STOCK PRODUCTS
-- ============================================

SELECT
    p.product_name,
    i.quantity,
    i.reorder_level
FROM inventory i
JOIN products p
    ON i.product_id = p.product_id
WHERE i.quantity <= i.reorder_level;


-- ============================================
-- 13. OUT-OF-STOCK PRODUCTS
-- ============================================

SELECT
    p.product_name,
    i.quantity
FROM inventory i
JOIN products p
    ON i.product_id = p.product_id
WHERE i.quantity = 0;


-- ============================================
-- 14. TOTAL INVENTORY VALUE
-- ============================================

SELECT
    SUM(p.price * i.quantity) AS total_inventory_value
FROM products p
JOIN inventory i
    ON p.product_id = i.product_id;


-- ============================================
-- 15. PRODUCT RATINGS
-- ============================================

SELECT
    p.product_name,
    ROUND(AVG(r.rating), 2) AS average_rating,
    COUNT(r.review_id) AS number_of_reviews
FROM products p
JOIN reviews r
    ON p.product_id = r.product_id
GROUP BY
    p.product_id,
    p.product_name
ORDER BY average_rating DESC;


-- ============================================
-- 16. HIGHLY RATED PRODUCTS
-- ============================================

SELECT
    p.product_name,
    ROUND(AVG(r.rating), 2) AS average_rating
FROM products p
JOIN reviews r
    ON p.product_id = r.product_id
GROUP BY
    p.product_id,
    p.product_name
HAVING AVG(r.rating) >= 4.5
ORDER BY average_rating DESC;


-- ============================================
-- 17. MOST-REVIEWED PRODUCTS
-- ============================================

SELECT
    p.product_name,
    COUNT(r.review_id) AS review_count
FROM products p
JOIN reviews r
    ON p.product_id = r.product_id
GROUP BY
    p.product_id,
    p.product_name
ORDER BY review_count DESC;


-- ============================================
-- 18. SUPPLIERS AND THEIR PRODUCTS
-- ============================================

SELECT
    s.supplier_name,
    p.product_name,
    ps.supplier_price,
    ps.supply_quantity
FROM product_suppliers ps
JOIN suppliers s
    ON ps.supplier_id = s.supplier_id
JOIN products p
    ON ps.product_id = p.product_id
ORDER BY s.supplier_name;


-- ============================================
-- 19. CHEAPEST SUPPLIER FOR IPHONE 15
-- ============================================

SELECT
    p.product_name,
    s.supplier_name,
    ps.supplier_price
FROM product_suppliers ps
JOIN products p
    ON ps.product_id = p.product_id
JOIN suppliers s
    ON ps.supplier_id = s.supplier_id
WHERE p.product_id = 1
ORDER BY ps.supplier_price ASC;