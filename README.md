# Detect Fall (Hệ thống Phát hiện Té ngã)

Dự án này cung cấp các công cụ và tiện ích để xây dựng một hệ thống phát hiện té ngã (Fall Detection) thông minh qua Camera, kết hợp AI Vision và Home Assistant.

## 📂 Cấu trúc dự án

Dự án bao gồm các thành phần chính sau:

- **`go2rtc/`**: Chứa công cụ `go2rtc` (kèm file chạy `.exe` cho Windows và file cấu hình `.yaml`). Đây là máy chủ streaming tốc độ cao giúp truyền phát video từ các luồng Camera (RTSP/WebRTC) với độ trễ cực thấp.
- **`my_hass_addon_public/`**: Thư mục submodule chứa các Add-on dành riêng cho Home Assistant, bao gồm:
  - 🏃 **`fall_detection_web`**: Giao diện Web riêng biệt để chạy mô hình nhận diện người (YOLO) kết hợp AI xác minh hành vi té ngã, từ đó gửi cảnh báo qua Telegram.
  - 👁️ **`simple_ai_vision`**: Add-on nhẹ tích hợp trực tiếp vào Home Assistant, tự động lấy snapshot từ camera (hoặc qua go2rtc) gửi cho AI Vision API phân tích dựa trên sự kiện (motion trigger) và gửi thông báo.

## 🚀 Hướng dẫn cơ bản

### 1. Khởi chạy go2rtc (Stream Server)
- Mở thư mục `go2rtc/`.
- Cấu hình các nguồn camera của bạn trong file `go2rtc.yaml`.
- Chạy file `go2rtc.exe` để bắt đầu server stream. (Ví dụ: Server sẽ cung cấp luồng RTSP/WebRTC tại địa chỉ localhost của bạn).

### 2. Sử dụng Home Assistant Add-on
- Nếu bạn đang sử dụng Home Assistant, bạn có thể dễ dàng cài đặt các tính năng AI nhận diện hình ảnh.
- Vui lòng tham khảo chi tiết cách cài đặt trong tài liệu: [`my_hass_addon_public/README.md`](./my_hass_addon_public/README.md).
- Hoặc thêm URL sau vào mục Custom Repositories trong Home Assistant Add-on Store:
  `https://github.com/tdnhat1809/detect_fall` (hoặc URL repository nguồn tương ứng).

## 🔗 Liên kết

- GitHub Repository: [tdnhat1809/detect_fall](https://github.com/tdnhat1809/detect_fall)
