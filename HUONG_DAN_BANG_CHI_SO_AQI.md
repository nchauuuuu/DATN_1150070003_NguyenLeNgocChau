# Bảng chỉ số chất lượng không khí — AERIS HCMC

## Các đại lượng

| Biến | Trường API | Đơn vị hiển thị |
|---|---|---|
| Chỉ số chất lượng không khí Mỹ | `us_aqi` | US AQI (không có đơn vị) |
| Bụi mịn | `pm2_5` | µg/m³ |
| Bụi PM10 | `pm10` | µg/m³ |
| Khí CO | `carbon_monoxide` | µg/m³ |
| Khí NO₂ | `nitrogen_dioxide` | µg/m³ |
| Khí SO₂ | `sulphur_dioxide` | µg/m³ |
| Khí ôzôn | `ozone` | µg/m³ |
| Chỉ số UV | `uv_index` | không có đơn vị |
| Nhiệt độ | `temperature_2m` | °C |
| Độ ẩm tương đối | `relative_humidity_2m` | % |
| Gió | `wind_speed_10m` | km/h; API được gọi với m/s, ứng dụng nhân 3,6 |

## Cập nhật dữ liệu

- Open-Meteo Air Quality API với `domains=cams_global`: các nồng độ ô nhiễm và US AQI.
- Open-Meteo Forecast API: điều kiện thời tiết. Đối chiếu các giá trị theo **cùng mốc giờ Asia/Ho_Chi_Minh**.
- Chỉ chọn mốc thời gian nguồn không ở tương lai và không cũ quá 9 giờ. Chỉ số chưa được API trả về sẽ hiển thị `—`; không dùng dữ liệu tháng 3/2026 làm hiện trạng.
- Bộ nhớ đệm trên backend tự làm mới sau 25 phút; tốc độ phát hành dữ liệu CAMS Global do nhà cung cấp quyết định, không phải số đo thời gian thực từ cảm biến.
- Nếu không đủ 48 giờ đầy đủ với 14 biến đầu vào, mô hình học sâu không đưa ra dự báo; hệ thống vẫn có thể hiển thị các chỉ số hiện trạng còn hợp lệ.

## Khoa học và nguồn dữ liệu

US AQI được cung cấp trực tiếp từ Open-Meteo, không suy ra từ một phép đo PM2.5 theo giờ. Mức AQI Mỹ dùng các ngưỡng chuẩn được Open-Meteo tài liệu hóa. Không được gọi đây là AQI⁺ của IQAir và không đối chiếu số trực tiếp nếu khác nguồn hoặc khác phương pháp tổng hợp. Tất cả số liệu CAMS là **ước tính trên lưới mô hình**, không phải đo trực tiếp tại trạm. Lưới dự báo CAMS Global có độ phân giải khoảng 45 km, đầu ra gốc theo bước 3 giờ và cập nhật mô hình khoảng 12 giờ/lần (tùy tình trạng nhà cung cấp).

Các ảnh TP.HCM thay theo bốn khung giờ sáng–trưa–chiều–tối ở múi giờ Việt Nam, không phải ảnh từ camera trực tuyến. Ảnh Pexels tải và lưu vào `_ANH_PEXELS` khi máy có Internet, không bao gồm trong ZIP này. Giấy phép và trang nguồn lưu trong `NGUON_DU_LIEU_VA_THU_VIEN.md`.

## Trình diễn và kiểm thử

Từ thư mục gốc ZIP, mở `CHAY_AERIS.bat` trên Windows 64-bit. Trong trang Tổng quan, đối chiếu timestamp nguồn bên phải tiêu đề bảng AQI, kiểm tra các chỉ số chất lượng không khí và khí tượng. Khi đang offline, các số liệu hiện tại sẽ để `—` thay vì giả lập. Các trang đánh giá lịch sử vẫn hoạt động.

Thử nghiệm lập trình: `cd MA_NGUON/PORTABLE_GO && go test ./... && go run . --verify`. Giao diện đã được kiểm tra trên Chromium với API giả lập, nhưng việc gọi Open-Meteo trực tiếp và chạy `AERIS.exe` trên Windows chưa được kiểm chứng trong môi trường dựng gói.
