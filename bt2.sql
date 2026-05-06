CREATE DATABASE hotel_search;
USE hotel_search;


CREATE TABLE Hotels (
    hotel_id INT PRIMARY KEY AUTO_INCREMENT,
    hotel_name VARCHAR(255),
    city VARCHAR(100)
);


CREATE TABLE Rooms (
    room_id INT PRIMARY KEY AUTO_INCREMENT,
    hotel_id INT,
    room_name VARCHAR(100),
    price DECIMAL(12,2),
    FOREIGN KEY (hotel_id) REFERENCES Hotels(hotel_id)
);


INSERT INTO Hotels (hotel_name, city) VALUES
('Sunshine Hotel', 'Đà Nẵng'),
('Ocean View', 'Nha Trang'),
('Capital Stay', 'Hà Nội'),
('Luxury Palace', 'Hồ Chí Minh');


INSERT INTO Rooms (hotel_id, room_name, price) VALUES

(1, 'Phòng Tiêu Chuẩn', 500000),
(1, 'Phòng Cao Cấp', 800000),
(1, 'Phòng Suite', 1200000),

-- Ocean View
(2, 'Phòng Tiêu Chuẩn', 600000),
(2, 'Phòng Cao Cấp', 900000),

-- Capital Stay
(3, 'Phòng Tiêu Chuẩn', 400000),
(3, 'Phòng Cao Cấp', 700000),
(3, 'Phòng Suite', 1500000),

-- Luxury Palace
(4, 'Phòng Tiêu Chuẩn', 1000000),
(4, 'Phòng Cao Cấp', 1500000),
(4, 'Phòng Suite', 2500000);

select hotel_id,  min(price) Min_price FROM Rooms
GROUP BY hotel_id
having Min_price>0;