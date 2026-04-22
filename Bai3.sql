


-- Bảng ORDERS
CREATE TABLE ORDERS (
    OrderID INT AUTO_INCREMENT PRIMARY KEY,          -- Mã đơn
    OrderDate DATETIME DEFAULT CURRENT_TIMESTAMP,    -- Ngày đặt, mặc định ngày hiện tại
    TotalAmount DECIMAL(10,2) NOT NULL,              -- Tổng tiền
    CustomerID INT NOT NULL,                         -- Mã khách hàng
    
    CONSTRAINT fk_customer FOREIGN KEY (CustomerID) REFERENCES CUSTOMERS(CustomerID)
);
