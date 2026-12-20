# Nguồn dữ liệu và tài nguyên

- Bộ dữ liệu nghiên cứu (PM2.5 trạm OpenAQ + khí tượng): https://github.com/thaortrinh/pm25-hcmc
- US AQI và PM2.5/PM10/CO/NO2/SO2/O3/UV cập nhật từ mô hình khí quyển CAMS Global, không phải quan trắc tại trạm, qua Open-Meteo Air Quality API: https://open-meteo.com/en/docs/air-quality-api
- Thông tin khí tượng đồng bộ: Open-Meteo Forecast API: https://open-meteo.com/en/docs
- Ghi nhận CAMS và Open-Meteo theo yêu cầu của nhà cung cấp dữ liệu.
- Ảnh chụp TP.HCM: bộ ảnh Pexels lưu sau khi chạy có mạng. https://www.pexels.com/license/ (không bắt buộc ghi credit hiển thị trên ảnh).
- Plotly: gói thư viện JavaScript trong `assets/static/plotly.min.js`.
- Mô hình: các trọng số PyTorch và CatBoost gốc cùng checkpoint xuất sang Go đã được giữ nguyên; chỉ bổ sung bộ thu thập và chuẩn bị đầu vào mới.

Lưu ý: chưa có đánh giá độc lập trên quan trắc cùng thời kỳ cho đầu vào mô phỏng CAMS. Các chỉ số RMSE/MAE lịch sử không được suy diễn là độ chính xác của trường hợp trực tuyến.

- Trang IQAir được dùng để tham khảo **nhóm chỉ số và tổ chức thông tin**, không được sử dụng làm API dữ liệu: https://www.iqair.com/vi/air-quality/vietnam/ho-chi-minh-city/ho-chi-minh-city. US AQI của Open-Meteo **không đồng nhất** với AQI⁺ của IQAir.
- Website Chọn Web được tham khảo về cách tổ chức menu, bố cục website: https://chonweb.vn/ ; mã nguồn không sao chép giao diện của bên thứ ba.
