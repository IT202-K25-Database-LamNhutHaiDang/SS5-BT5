CREATE DATABASE marketing_system;
USE marketing_system;

CREATE TABLE Users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    total_orders INT DEFAULT 
);

-- =========================================
-- 3. CHÈN DỮ LIỆU MẪU
-- =========================================
INSERT INTO Users (full_name, email, total_orders)
VALUES 
('Nguyen Van A', 'a@gmail.com', 600),
('Tran Thi B', 'b@gmail.com', 250),
('Le Van C', 'c@gmail.com', 80),
('Pham Thi D', 'd@gmail.com', NULL),
('Hoang Van E', 'e@gmail.com', 120);


SELECT 
    -- Tên khách hàng
    full_name AS Ten_Khach_Hang,

    -- Xếp hạng khách hàng theo số đơn hàng
    CASE 
        -- Nếu > 500 đơn => khách VIP Kim Cương
        WHEN COALESCE(total_orders, 0) > 500 THEN 'Kim Cương'

        -- Nếu từ 100 đến 500 đơn => khách Vàng
        WHEN COALESCE(total_orders, 0) BETWEEN 100 AND 500 THEN 'Vàng'

        -- Nếu dưới 100 đơn hoặc NULL => khách Bạc
        ELSE 'Bạc'
    END AS Xep_Hang

FROM Users;