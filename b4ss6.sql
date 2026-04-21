CREATE DATABASE hotel_analysis;
USE hotel_analysis;

CREATE TABLE Bookings (
    id INT AUTO_INCREMENT PRIMARY KEY,
    hotel_id INT,
    total_price DECIMAL(12,2),
    status VARCHAR(50)
);

SELECT 
    hotel_id,
    COUNT(*) AS total_completed_orders,
    AVG(total_price) AS avg_revenue
FROM Bookings
WHERE status = 'COMPLETED'   
GROUP BY hotel_id
HAVING 
    COUNT(*) >= 50           
    AND AVG(total_price) > 3000000;  