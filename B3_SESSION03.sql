CREATE DATABASE B3;
USE B3;
CREATE TABLE Drivers (
    driver_id INT PRIMARY KEY,
    driver_name VARCHAR(100),
    `status` VARCHAR(20),       -- AVAILABLE, BUSY, OFFLINE
    trust_score INT,          -- Điểm tín nhiệm
    distance_km DECIMAL(5,2)  -- Khoảng cách tới quán
);
INSERT INTO Drivers (driver_id, driver_name, `status`, trust_score, distance_km) VALUES
(1, 'Nguyễn Văn A', 'AVAILABLE', 85, 1.5),
(2, 'Trần Thị B', 'AVAILABLE', 92, 1.5),
(3, 'Lê Văn C', 'BUSY', 95, 0.5),
(4, 'Phạm Văn D', 'AVAILABLE', 75, 0.8),
(5, 'Hoàng Văn E', 'AVAILABLE', 88, 2.1),
(6, 'Hoàng Văn f', 'AVAILABLE', 88, 2.4),
(7, 'Lê Văn G', 'AVAILABLE', 88, 2.5);

SELECT * FROM Drivers
WHERE status = 'AVAILABLE' 
  AND trust_score >= 80
ORDER BY distance_km ASC, trust_score DESC;