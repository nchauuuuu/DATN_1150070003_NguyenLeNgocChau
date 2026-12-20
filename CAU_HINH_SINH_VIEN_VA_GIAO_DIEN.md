# AERIS HCMC — Bản đồ án tốt nghiệp (09/11/2026)

## Chạy chương trình

Giải nén trọn gói trên Windows 64-bit, chạy `CHAY_AERIS.bat` hoặc `AERIS.exe`. Giữ `THONG_TIN_SINH_VIEN.json` bên cạnh `AERIS.exe`.

## Thông tin sinh viên

Mở `THONG_TIN_SINH_VIEN.json` bằng Notepad (lưu UTF-8), chỉnh sửa thông tin nếu có thay đổi; hiện chỉ còn trường lớp chưa được cung cấp:

```json
{
  "student_name": "Nguyễn Lê Ngọc Châu",
  "student_id": "1150070003",
  "student_class": "",
  "supervisor_name": "TS. Dương Thị Thúy Nga",
  "graduation_year": 2026
}
```

Tên sinh viên, MSSV và giảng viên hướng dẫn đã được xác nhận và hiển thị tại footer. Chưa có thông tin lớp nên mục lớp được ẩn. Khi có lớp, điền đúng vào `student_class` rồi tải lại trang; không cần biên dịch lại EXE.

## Giao diện

- Header xanh than trầm trên ảnh, menu ngang nhất quán; tiêu đề có chân kế thừa từ giao diện gốc, nội dung sans-serif rõ ràng. Bố cục dữ liệu phẳng, ít hiệu ứng.
- Hero sử dụng ảnh chụp TP.HCM từ Pexels, chọn nhóm theo **múi giờ Asia/Ho_Chi_Minh**: sáng 05:00–10:59, trưa 11:00–14:59, chiều 15:00–17:59, tối 18:00–04:59.
- Trong mỗi ngày và mỗi khung giờ, chọn một ảnh ổn định; thay cảnh khi bước sang khung giờ kế tiếp. Ảnh minh họa cho **thời điểm trình bày**, không phải webcam hay quan sát trực tiếp thời tiết.
- Ảnh cần Internet vào lần đầu (hệ thống tải và lưu ở `_ANH_PEXELS`); khi mất mạng và chưa có ảnh đã lưu, giao diện dùng nền màu trung tính theo buổi, không giả ảnh TP.HCM.
- Không có tên Pexels/caption ảnh trong hero hay footer. Danh sách và giấy phép sử dụng được ghi trong tài liệu nguồn.
- Footer có năm bản quyền, tên sinh viên, MSSV và giảng viên hướng dẫn; tên lớp sẽ hiển thị khi được bổ sung.
- Bảng chỉ số mới: US AQI, PM2.5, PM10, O3, NO2, SO2, CO, nhiệt độ, độ ẩm, gió, UV. Các giá trị lấy từ cùng timestamp nguồn, không lấy dữ liệu riêng của IQAir.

## Phân biệt các loại thời gian

- **Giờ trên header/ảnh:** giờ của trình duyệt chuyển đổi sang múi giờ TP.HCM.
- **Thời điểm PM2.5:** thời điểm dữ liệu CAMS thực sự trả về; không thay bằng ngày máy tính nếu nguồn cũ/mất mạng.
- **Dự báo 6 giờ:** suy luận từ mô hình đã huấn luyện khi đủ 48 giờ đầu vào được API cung cấp.

Kết quả suy luận trực tuyến vẫn cần đánh giá ngoài miền dữ liệu huấn luyện; giao diện không có nghĩa là đã đo chất lượng không khí thực tế tại thời điểm mở trang.
