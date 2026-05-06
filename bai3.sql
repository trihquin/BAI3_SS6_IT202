create database bai3_ss6;
use bai3_ss6;

CREATE TABLE Bookings (
    BookingID INT PRIMARY KEY AUTO_INCREMENT,
    UsersID INT,
    HotelID INT,
    Revenue DECIMAL(12,0),
    status ENUM ('COMPLETED', 'CANCELLED', 'WAITING')
);

INSERT INTO Bookings (UsersID, HotelID, Revenue, status) 
VALUES
(1, 1, 1000000, 'CANCELLED'),
(1, 2, 1200000, 'CANCELLED'),
(1, 3, 1400000, 'CANCELLED'),
(1, 1, 1600000, 'CANCELLED'),
(1, 2, 1800000, 'CANCELLED'),
(1, 3, 2000000, 'CANCELLED'),
(1, 1, 2200000, 'COMPLETED'),
(1, 2, 2400000, 'COMPLETED'),
(1, 3, 2600000, 'WAITING'),
(1, 1, 2800000, 'WAITING'),
(2, 1, 1000000, 'CANCELLED'),
(2, 2, 1200000, 'CANCELLED'),
(2, 3, 1400000, 'COMPLETED'),
(2, 1, 1600000, 'COMPLETED'),
(2, 2, 1800000, 'WAITING'),
(2, 3, 2000000, 'WAITING'),
(3, 1, 1000000, 'CANCELLED'),
(3, 2, 1200000, 'CANCELLED'),
(3, 3, 1400000, 'COMPLETED'),
(3, 1, 1600000, 'WAITING');


SELECT UsersID, COUNT(*) AS total_bookings, SUM(status = 'CANCELLED') AS total_cancelled,
CASE
WHEN COUNT(*) >= 10  AND SUM(status = 'CANCELLED') > 5 
THEN 'Khả nghi'
ELSE 'Bình thường'
END AS note
FROM Bookings
GROUP BY UsersID

-- ý tưởng: đếm toàn bộ để có được số liệu của tổng số booking, tính tổng trạng thái là CANCELLED.
-- Sau đó sử dụng cấu trúc CASE WHEN nếu tổng số booking >= 10 và tổng trạng thái là CANCELLED > 5 của một người (bằng cách gom nhóm GROUP BY theo user_id) thì hiển thị là Khả nghi vào cột note(được tạo tự động bằng CASE WHEN)