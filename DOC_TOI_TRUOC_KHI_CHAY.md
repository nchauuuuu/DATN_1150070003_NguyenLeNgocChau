# AERIS HCMC — Giao diện đồ án tốt nghiệp (09/11/2026)

## Mở trên Windows 64-bit

1. Giải nén toàn bộ ZIP.
2. Mở thư mục `AERIS_HCMC_AQI_MO_RONG_2026`.
3. Nhấp đúp `CHAY_AERIS.bat` hoặc `AERIS.exe`.
4. Chương trình mở `http://127.0.0.1:8026` trong trình duyệt (tự chọn cổng khác nếu cổng này bận).
5. Để dừng, nhấn nút nguồn ⏻ trên thanh điều hướng.

Không cần cài Python, PyTorch hoặc Go để chạy EXE. Trọng số của 5 mô hình và kết quả nghiên cứu được nhúng trong EXE. Máy tính cần Internet nếu muốn đồng bộ PM2.5 mới và tải ảnh TP.HCM lần đầu.

## Các chức năng chính

- **Trang tổng quan:** bảng chỉ số US AQI, PM2.5, PM10, CO, NO₂, SO₂, O₃, nhiệt độ, độ ẩm, tốc độ gió và UV, cùng PM2.5 ước tính mới nhất lấy từ mô hình khí quyển CAMS Global thông qua Open-Meteo (nếu nguồn trực tuyến truy cập được). Mốc thời gian là timestamp của dữ liệu nguồn, không đơn thuần là đồng hồ trên máy.
- **Dự báo 6 giờ:** khi ghép đủ 48 giờ PM2.5 ước tính + khí tượng phù hợp, thực thi trực tiếp checkpoint của mô hình TCN hoặc mô hình khác để dự báo t+1 đến t+6. Người dùng vẫn có thể chọn tái hiện thí nghiệm trên dữ liệu lịch sử hoặc mẫu kiểm tra.
- **Đánh giá mô hình:** giữ bộ kết quả và thí nghiệm lịch sử trên tập kiểm tra, không coi kết quả này là hiệu năng đã thẩm định trên dữ liệu CAMS mới.
- **Giải thích mô hình:** giữ kết quả SHAP/IG đã tính sẵn; chưa phải XAI động cho từng cửa sổ dữ liệu mới.
- **Ảnh TP.HCM:** ảnh chụp thật từ Pexels; tự tải và lưu trong `_ANH_PEXELS`. Không hiển thị đường dẫn và ghi chú nguồn ảnh trên hero. Khi chưa tải được ảnh, dùng nền màu sạch thay cho tranh vector.
- **Footer:** có thương hiệu AERIS, © 2026, sinh viên Nguyễn Lê Ngọc Châu (MSSV 1150070003), giảng viên hướng dẫn TS. Dương Thị Thúy Nga và liên kết điều hướng. Thông tin lớp chưa được cung cấp nên được ẩn.

## Nguồn và cách hiểu số liệu

1. Open-Meteo Air Quality API (`https://open-meteo.com/en/docs/air-quality-api`) cung cấp ước tính PM2.5 từ CAMS Global. Dữ liệu này **không phải số đo trực tiếp từ trạm quan trắc**. Open-Meteo ghi rõ nguồn CAMS Global có lưới khoảng 45 km, cập nhật đầu vào khí quyển định kỳ.
2. Thời tiết lấy từ Open-Meteo Forecast API; wind speed được yêu cầu ở đơn vị m/s. Kết hợp thành 14 đặc trưng ở 48 mốc giờ liên tục để chạy mô hình gốc.
3. Dữ liệu lịch sử dùng đánh giá có từ 19/11/2024 đến 22/03/2026 và lấy từ `https://github.com/thaortrinh/pm25-hcmc` (nguồn OpenAQ + khí tượng Open-Meteo).
4. Dự báo AERIS trên đầu vào CAMS là **suy luận ngoài miền nguồn dữ liệu huấn luyện**. Muốn khẳng định độ chính xác thực tế cần bộ quan trắc mới độc lập để đánh giá.
5. Nếu API mất mạng, lỗi hoặc trả dữ liệu cũ hơn ngưỡng kiểm tra 9 giờ, trang tổng quan hiển thị trạng thái không có số liệu mới; **không tự thay bằng dữ liệu tháng 03/2026**. Trang nghiên cứu lịch sử vẫn mở được.
6. Theo giấy phép Pexels, không bắt buộc ghi credit trên từng hình. Việc sử dụng và lưu ảnh vẫn phải tuân thủ các hạn chế trong giấy phép: https://www.pexels.com/license/.
7. Theo yêu cầu nguồn dữ liệu của Open-Meteo, cần ghi nhận CAMS và Open-Meteo; thông tin được đặt ở mục Phương pháp và hộp Thông tin nguồn dữ liệu thay vì footer.

## Kiểm thử đã thực hiện

- `go build` trên Linux: đạt.
- `go run . --verify` đối chiếu checkpoint 5 mô hình × 5 mẫu đã lưu: đạt; sai số tối đa 0,00001170 µg/m³.
- Kiểm thử API giả lập trên localhost: `/api/live` nhận PM2.5 mới, ghép 48×14 đầu vào; `/api/forecast?mode=live` trả 6 giờ dự báo bằng TCN: đạt.
- Kiểm tra cú pháp JavaScript: đạt.
- Không thể truy cập Internet ngoài từ môi trường dựng gói để xác nhận *giá trị thực* của API và tải sẵn ảnh vào ZIP.
- Đã kiểm tra giao diện bằng Chromium với HTML/CSS/JS gốc và API localhost được chuyển tiếp vào trình duyệt: màn hình 1440 px và 390 px, bảng chỉ số, biểu đồ Plotly, footer và menu di động đều đạt; không có lỗi JavaScript hoặc tràn ngang. Ảnh chụp kiểm thử dùng dữ liệu giả lập; **chưa thử trực tiếp bản EXE trên Windows**.

## Thông tin tác giả

Dữ liệu tác giả được khai báo trong `THONG_TIN_SINH_VIEN.json` đặt cạnh `AERIS.exe` và được trình bày ở footer. Trường `student_class` đang để trống vì chưa có xác nhận chính thức.

## Các đường dẫn cần lưu ý

- `AERIS.exe`: bản build mới cho Windows 64-bit.
- `MA_NGUON/PORTABLE_GO/live.go`: bộ đồng bộ và ánh xạ các chỉ số mới theo cùng mốc giờ.
- `MA_NGUON/PORTABLE_GO/live_test.go`: kiểm thử API giả lập, sự đồng bộ timestamp và chuyển đổi đơn vị gió.
- `MA_NGUON/PORTABLE_GO/assets/static/aeris-design.css`: CSS kế thừa phong cách gốc và bảng AQI.
- `MA_NGUON/PORTABLE_GO/assets/static/`: giao diện HTML/CSS/JS.
- `SHA256SUMS.txt`: danh sách checksum SHA-256 của gói phát hành.
