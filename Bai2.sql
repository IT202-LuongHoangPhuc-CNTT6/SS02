-- 1. Phân tích điểm còn thiếu 
-- Email: Cần ràng buộc NOT NULL và có thể thêm UNIQUE để tránh trùng email.
-- Age: Cần ràng buộc CHECK (Age >= 0) để đảm bảo tuổi hợp lệ.
-- FullName: chưa có ràng buộc, nhưng thường nên NOT NULL để tránh khách hàng không tên.

-- 2. Sữa lỗi 

CREATE TABLE CUSTOMERS (
    CustomerID int primary key,
    FullName varchar(100),
    Email varchar(100),
    Age int
);

-- Không cho phép Email rỗng và đảm bảo duy nhất 
ALTER TABLE CUSTOMERS
MODIFY Email varchar(100) not null unique;

ALTER TABLE CUSTOMERS 
MODIFY FullName varchar(100) not null;

ALTER TABLE CUSTOMERS 
ADD CONSTRAINT ckh_age check (Age >= 0);
