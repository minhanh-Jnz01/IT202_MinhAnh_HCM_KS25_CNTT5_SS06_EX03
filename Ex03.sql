-- Hệ thống cần tìm những khách hàng có dấu hiệu:
-- Đặt phòng rất nhiều lần
-- Nhưng cũng hủy rất nhiều lần

-- Bước 1: Gom các đơn theo từng khách hàng
-- Bước 2: Đếm tổng số đơn của mỗi người
-- Bước 3: Chỉ đếm đơn bị hủy

SELECT user_id, COUNT(*) AS total_orders,
    SUM(
        CASE 
            WHEN status = 'CANCELLED' THEN 1
            ELSE 0
        END
    ) AS cancelled_orders
FROM bookings
GROUP BY user_id
HAVING COUNT(*) >= 10
AND SUM(
        CASE 
            WHEN status = 'CANCELLED' THEN 1
            ELSE 0
        END
    ) > 5;