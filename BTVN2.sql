
/* NGUYÊN NHÂN LỖI:
   1. Thiếu tính nhất quán (Non-deterministic Result): 
      Trong SQL, dữ liệu trong bảng không được lưu trữ theo một thứ tự mặc định 
      cố định nào (theo lý thuyết tập hợp). Khi sử dụng LIMIT mà không có ORDER BY, 
      hệ quản trị cơ sở dữ liệu sẽ trả về 5 bản ghi bất kỳ mà nó quét thấy đầu tiên.
   
   2. Sự thay đổi khi Refresh: 
      Tùy vào trạng thái của bộ nhớ đệm (cache) hoặc các tiến trình ghi dữ liệu 
      song song, thứ tự quét bản ghi có thể thay đổi, dẫn đến việc danh sách 
      quán ăn bị nhảy ngẫu nhiên mỗi khi người dùng tải lại trang.

   3. Sai lệch nghiệp vụ: 
      Yêu cầu của Product Owner (PO) là lấy quán "mới lên sàn" (dựa trên created_at). 
      Việc chỉ dùng LIMIT mà bỏ qua thời gian tạo khiến kết quả trả về có thể là 
      những quán cũ từ năm ngoái, không đáp ứng đúng tiêu chí "mới nhất".
*/
-- Câu lệnh truy vấn cũ (LỖI):
-- SELECT restaurant_name, created_at FROM Restaurants LIMIT 5;

/* CÂU LỆNH TRUY VẤN ĐÃ SỬA:
   Để lấy đúng 5 nhà hàng mới nhất, ta cần sắp xếp cột created_at theo 
   thứ tự giảm dần (DESC - từ mới nhất đến cũ nhất) trước khi giới hạn kết quả.
*/
SELECT 
    restaurant_name, 
    created_at
FROM 
    Restaurants
ORDER BY 
    created_at DESC
LIMIT 5;
/*
   GHI CHÚ THÊM:
   - Để câu lệnh trên chạy nhanh hơn khi bảng Restaurants có hàng triệu bản ghi, 
     nên đánh Index cho cột [created_at].
   - Syntax này áp dụng chuẩn cho MySQL, PostgreSQL. Nếu sử dụng SQL Server, 
     ta thay thế bằng mệnh đề SELECT TOP 5 ... ORDER BY created_at DESC.
*/