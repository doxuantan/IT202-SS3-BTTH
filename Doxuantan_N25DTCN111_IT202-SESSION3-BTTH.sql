-- ================================
-- 1. TẠO BẢNG (DDL)
-- ================================
DROP TABLE IF EXISTS PRODUCTS;

CREATE TABLE PRODUCTS (
    ProductID VARCHAR(10) PRIMARY KEY,
    ProductName VARCHAR(100) NOT NULL,
    Size VARCHAR(10),
    Price DECIMAL(10,2) NOT NULL CHECK (Price >= 0)
);

-- ================================
-- 2. INSERT DỮ LIỆU (ĐÃ SỬA LỖI)
-- ================================
-- Lưu ý: P04 ban đầu -200000 là sai -> sửa thành 200000

INSERT INTO PRODUCTS (ProductID, ProductName, Size, Price) VALUES
('P01', 'Áo sơ mi trắng', 'L', 250000),
('P02', 'Quần Jean xanh', 'M', 450000),
('P03', 'Áo thun Basic', 'XL', 150000),
('P04', 'Áo hoodie', NULL, 200000);

-- ================================
-- 3. UPDATE DỮ LIỆU
-- ================================

-- 3.1 Giảm giá riêng P02 còn 400000
UPDATE PRODUCTS
SET Price = 400000
WHERE ProductID = 'P02';

-- 3.2 Khôi phục giá (tăng toàn bộ 10%)
UPDATE PRODUCTS
SET Price = Price * 1.1;

-- ================================
-- 4. DELETE
-- ================================
-- Xóa sản phẩm P03
DELETE FROM PRODUCTS
WHERE ProductID = 'P03';

-- ================================
-- 5. SELECT (TRUY VẤN)
-- ================================

-- 5.1 Xem toàn bộ sản phẩm
SELECT * FROM PRODUCTS;

-- 5.2 In nhãn sản phẩm (Tên + Size)
SELECT ProductName, Size
FROM PRODUCTS;

-- 5.3 Tìm sản phẩm giá > 300000
SELECT *
FROM PRODUCTS
WHERE Price > 300000;