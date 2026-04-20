USE B4;

CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    customer_name VARCHAR(100),
    status VARCHAR(20), 
    cancel_reason VARCHAR(50)
);

INSERT INTO Orders (order_id, customer_name, status, cancel_reason) VALUES
(101, 'Khách A', 'CANCELLED', 'KHACH_HUY'),
(102, 'Khách B', 'CANCELLED', 'QUAN_DONG_CUA'),
(103, 'Khách C', 'CANCELLED', 'BOM_HANG'),
(104, 'Khách D', 'COMPLETED', NULL),
(105, 'Khách E', 'CANCELLED', 'KHONG_CO_TAI_XE'),
(106, 'Khách F', 'CANCELLED', 'LY_DO_KHAC');


SELECT order_id, customer_name, cancel_reason
FROM Orders
WHERE cancel_reason IN ('KHACH_HUY', 'QUAN_DONG_CUA', 'KHONG_CO_TAI_XE', 'BOM_HANG');

SELECT * FROM Orders
WHERE status != 'CANCELLED' OR status IS NULL;