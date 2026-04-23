-- Tạo bảng Học viên
CREATE TABLE Students (
    id INT PRIMARY KEY,
    name VARCHAR(50),
    email VARCHAR(50)
);

-- Tạo bảng Thanh toán (Lịch sử mua khóa học)
CREATE TABLE Payments (
    payment_id INT PRIMARY KEY,
    student_id INT,
    amount DECIMAL(10, 2),
    payment_date DATE
); 
 -- Chèn 5 học viên
INSERT INTO Students (id, name, email) VALUES
(1, 'Nguyen Van A', 'vana@gmail.com'),   -- Đã mua năm 2024 (Loại)
(2, 'Le Thi B', 'thib@gmail.com'),       -- Đã mua năm 2023, nhưng 2024 chưa mua (Chọn)
(3, 'Tran Van C', 'vanc@gmail.com'),     -- Chưa từng mua bất kỳ cái gì (Chọn)
(4, 'Pham Thi D', 'thid@gmail.com'),     -- Đã mua năm 2024 (Loại)
(5, 'Hoang Van E', 'vane@gmail.com');    -- Đã mua cả 2023 và 2024 (Loại)

-- Chèn lịch sử thanh toán
INSERT INTO Payments (payment_id, student_id, amount, payment_date) VALUES
(101, 1, 2000000, '2024-03-15'), -- Ông A mua năm 2024
(102, 2, 1500000, '2023-12-20'), -- Bà B mua cuối năm 2023
(103, 4, 5000000, '2024-05-10'), -- Bà D mua năm 2024
(104, 5, 3000000, '2023-01-01'), -- Ông E mua năm 2023
(105, 5, 4500000, '2024-02-01'); -- Ông E mua tiếp năm 2024 

SELECT s.name, s.email
FROM Students AS s
WHERE NOT EXISTS (
    SELECT 1 
    FROM Payments AS p
    WHERE p.student_id = s.id 
      AND p.payment_date >= '2024-01-01' 
      AND p.payment_date <= '2024-12-31'
); 