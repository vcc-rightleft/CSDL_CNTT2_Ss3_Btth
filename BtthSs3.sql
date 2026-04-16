create database btthSs3;
use btthSs3;

CREATE TABLE products (
    MaSP VARCHAR(20) PRIMARY KEY,
    TenSP VARCHAR(255) NOT NULL,
    Size VARCHAR(10),
    Gia INT
);
INSERT INTO products (MaSP, TenSP, Size, Gia) 
VALUES
    ('P01', N'Áo sơ mi trắng', 'L', 250000),
    ('P02', N'Quần Jean xanh', 'M', 450000),
    ('P03', N'Áo thun Basic', 'XL', 150000),
    ('P04', N'Áo hoodie', NULL, -200000);
SET SQL_SAFE_UPDATES = 0;
UPDATE products
SET Gia = 400000
WHERE MaSP = 'P02';
UPDATE products
SET Gia = Gia * 1.1;
DELETE FROM products
WHERE MaSP = 'P03';
SET SQL_SAFE_UPDATES = 1;
SELECT * FROM products;