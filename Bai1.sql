-- Phân tích lý do sai:
-- sai lệch tài chính: do kiểu dữ liệu không phù hợp dẫn đến làm trong hoặc mất chính xác
-- Lãng phí tài nguyên: do chọn kiểu dữ liệu quá lớn như DEMICAL(18,2) gán cho giá sản phẩm là dư thừa và dùng TEXT cho mô tả sản phẩm mà không cần thiết

-- Sửa code
CREATE TABLE PRODUCTS (
    ID INT AUTO_INCREMENT PRIMARY KEY,       
    ProductName VARCHAR(100) NOT NULL,       
    Price DECIMAL(10,2) NOT NULL,            
    Description VARCHAR(500)                
);
