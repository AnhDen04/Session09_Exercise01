CREATE TABLE Orders
(
    order_id     BIGSERIAL PRIMARY KEY,
    customer_id  INT NOT NULL,
    order_date   DATE,
    total_amount NUMERIC(10, 2)
);

INSERT INTO Orders (customer_id, order_date, total_amount)
VALUES (1, '2025-10-01', 150000.00),
       (2, '2025-10-02', 200000.00),
       (5, '2025-10-03', 350000.00),
       (3, '2025-10-04', 120000.00),
       (5, '2025-10-05', 450000.00),
       (4, '2025-10-06', 500000.00),
       (1, '2025-10-07', 80000.00),
       (5, '2025-10-08', 950000.00);

--Kiểm tra tốc độ TRƯỚC khi tạo Index
EXPLAIN ANALYZE
SELECT *
FROM Orders
WHERE customer_id = 5; --Execution Time: 0.059 ms

--Tạo Index
CREATE INDEX idx_orders_customer_id ON Orders (customer_id);

--Kiểm tra tốc độ SAU khi tạo Index
EXPLAIN ANALYZE
SELECT *
FROM Orders
WHERE customer_id = 5; --Execution Time: 0.045 ms