use sakila;

/*=== [Cơ bản] 1. Đếm số khách hàng theo trạng thái hoạt động ===*/
SELECT 
    COUNT(CASE WHEN active = 1 THEN 1 END) AS ActiveCustomers,
    COUNT(CASE WHEN active = 0 THEN 1 END) AS InactiveCustomers
FROM customer;

/*===  [Cơ bản] 2. Danh sách tên phim viết hoa và độ dài ===*/
SELECT 
    UPPER(title) AS Title_Uppercase,
    LENGTH(title) AS Title_Length
FROM film;

/*===   [Khá] 3.Thống kê giao dịch thanh toán theo năm ===*/
SELECT 
    YEAR(payment_date) AS Year,
    SUM(amount) AS TotalAmount
FROM payment
GROUP BY YEAR(payment_date)
ORDER BY Year;

/*=== [Khá] 4.Phân loại độ dài mô tả phim ===*/
SELECT 
    description,
    LENGTH(description) AS Des_Length,
    CASE 
        WHEN LENGTH(description) < 50 THEN 'Ngắn'
        WHEN LENGTH(description) BETWEEN 50 AND 100 THEN 'Trung bình'
        ELSE 'Dài'
    END AS Des_Category
FROM film;

/*===  [Khá] 5. Tìm ngày thuê sớm nhất và muộn nhất ===*/
SELECT 
    MIN(rental_date) AS FirstRentalDate,
    MAX(rental_date) AS LastRentalDate
FROM rental;

/*=== [Khá] 6. Doanh thu trung bình mỗi khách hàng ===*/
SELECT 
    customer_id,
    AVG(amount) AS AveragePayment
FROM payment
GROUP BY customer_id;

/*=== [Giỏi] 7.Xử lý tên diễn viên ===*/
SELECT 
    CONCAT(
        SUBSTRING(last_name, 1, 3), 
        ' ', 
        UPPER(first_name)
    ) AS FullName_Format
FROM actor;

/*=== [Giỏi] 8.Phân loại thanh toán theo mùa ===*/
SELECT 
    CASE 
        WHEN MONTH(payment_date) BETWEEN 1 AND 3 THEN 'Xuân'
        WHEN MONTH(payment_date) BETWEEN 4 AND 6 THEN 'Hạ'
        WHEN MONTH(payment_date) BETWEEN 7 AND 9 THEN 'Thu'
        ELSE 'Đông'
    END AS Season,
    COUNT(*) AS TransactionCount
FROM payment
GROUP BY Season
ORDER BY 
    CASE Season
        WHEN 'Xuân' THEN 1
        WHEN 'Hạ' THEN 2
        WHEN 'Thu' THEN 3
        WHEN 'Đông' THEN 4
    END;

/*=== [Xuất sắc] 9. Tạo báo cáo VIEW ===*/
CREATE VIEW customer_payment_view AS
SELECT 
    customer_id,
    SUM(amount) AS TotalPayment,
    CASE 
        WHEN SUM(amount) < 50 THEN 'Ít'
        WHEN SUM(amount) BETWEEN 50 AND 100 THEN 'Trung bình'
        ELSE 'Nhiều'
    END AS PaymentCategory
FROM payment
GROUP BY customer_id;
SELECT * FROM customer_payment_view;
DROP VIEW customer_payment_view;
















