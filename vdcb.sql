/*1. PHÂN TÍCH KIẾN TRÚC: TẠI SAO CỘT 'room_name' GÂY LỖI ONLY_FULL_GROUP_BY?
--------------------------------------------------------------------------------
- Quy tắc toán học của phép gom nhóm (GROUP BY): 
    Khi bạn nhóm dữ liệu theo 'hotel_id', database sẽ thu gọn nhiều dòng của một 
    khách sạn thành 1 dòng duy nhất đại diện. 

- Sự xung đột dữ liệu:
    + Cột 'hotel_id': Hợp lệ (vì dùng để nhóm).
    + Cột 'MIN(price_per_night)': Hợp lệ (vì là hàm gộp, trả về 1 giá trị duy nhất).
    + Cột 'room_name': VI PHẠM. Một khách sạn có nhiều phòng (ví dụ: Phòng Deluxe, 
      Phòng Standard, Phòng Suite). Khi ép database trả về 1 dòng duy nhất cho 
      khách sạn đó, database không thể biết bạn muốn lấy tên của phòng nào trong 
      số các phòng trên.

- Kết luận: Trong chế độ Strict Mode (MySQL 8.0), mọi cột xuất hiện trong SELECT 
  mà không nằm trong hàm gộp (Aggregate Function) thì BẮT BUỘC phải xuất hiện trong 
  mệnh đề GROUP BY. Việc nhét 'room_name' vào mà không có hàm gộp là không xác định 
  về mặt logic (non-deterministic).

2. THỰC THI (GIẢI PHÁP VÁ LỖI):
--------------------------------------------------------------------------------
- Chúng ta loại bỏ 'room_name' để tuân thủ đúng quy tắc gom nhóm, tập trung vào 
  việc lấy giá rẻ nhất cho mỗi khách sạn.
================================================================================
*/

-- CÂU LỆNH SQL TRUY VẤN ĐÚNG:

SELECT 
	hotel_id,
    MIN(price_per_night) AS min_price 
FROM Rooms 
GROUP BY hotel_id ; 