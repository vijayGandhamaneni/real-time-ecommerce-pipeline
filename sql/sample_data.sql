-- ==============================
-- Insert Sample Data
-- ==============================

-- Customers
INSERT INTO customers (full_name, email, phone) VALUES
('Ravi Kumar', 'ravi.kumar@example.com', '9876543210'),
('Ananya Sharma', 'ananya.sharma@example.com', '9876500001'),
('Vikram Singh', 'vikram.singh@example.com', '9876500002'),
('Meera Nair', 'meera.nair@example.com', '9876500003'),
('Arjun Patel', 'arjun.patel@example.com', '9876500004');

-- Products
INSERT INTO products (name, category, price) VALUES
('iPhone 14', 'Electronics', 70000),
('Samsung Galaxy S23', 'Electronics', 65000),
('Nike Shoes', 'Fashion', 4500),
('Adidas T-Shirt', 'Fashion', 1200),
('Woodland Wallet', 'Accessories', 800);

-- Orders
INSERT INTO orders (customer_id, order_status, total_amount) VALUES
(1, 'delivered', 70000),
(2, 'delivered', 65000),
(3, 'cancelled', 4500),
(4, 'shipped', 1200),
(5, 'placed', 800);

-- Order Items
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES
(1, 1, 1, 70000),
(2, 2, 1, 65000),
(3, 3, 1, 4500),
(4, 4, 2, 1200),
(5, 5, 1, 800);

-- Payments
INSERT INTO payments (order_id, payment_method, payment_status, amount, txn_reference) VALUES
(1, 'UPI', 'success', 70000, 'TXN1001'),
(2, 'Card', 'success', 65000, 'TXN1002'),
(3, 'UPI', 'failed', 4500, 'TXN1003'),
(4, 'Wallet', 'pending', 1200, 'TXN1004'),
(5, 'COD', 'pending', 800, 'TXN1005');

-- Deliveries
INSERT INTO deliveries (order_id, pickup_time, dropoff_time, delivery_status, distance_km, delivery_partner) VALUES
(1, NOW() - INTERVAL '2 HOUR', NOW() - INTERVAL '1 HOUR', 'delivered', 12.5, 'BlueDart'),
(2, NOW() - INTERVAL '3 HOUR', NOW() - INTERVAL '2 HOUR', 'delivered', 8.0, 'Delhivery'),
(4, NOW(), NULL, 'shipped', 5.0, 'EcomExpress');

-- Ratings
INSERT INTO ratings (order_id, customer_id, rating_value, review_text) VALUES
(1, 1, 5, 'Excellent phone and quick delivery'),
(2, 2, 4, 'Good product, delivery on time'),
(3, 3, 2, 'Order cancelled due to payment failure');
