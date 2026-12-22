# QLDT UTC (iOS Wrapper)

Ứng dụng iOS đóng gói cổng thông tin quản lý đào tạo **https://qldt.utc.edu.vn** bằng SwiftUI + `WKWebView`.

## Tính năng
- Mở trực tiếp `https://qldt.utc.edu.vn` và lưu phiên đăng nhập (cookies).
- Kéo để tải lại trang (pull-to-refresh).
- Thanh tiến trình tải trang ở phía trên.
- Thanh điều hướng gọn: Quay lại / Tiếp / Trang chủ / Tải lại / Mở bằng Safari.
- Hỗ trợ `alert()`, `confirm()`, `prompt()` và link mở tab mới (`target="_blank"`).
- Màn hình báo lỗi mất mạng bằng tiếng Việt kèm nút **Thử lại**.

## Cách tải file `.ipa`
1. Vào tab **Actions** trên repository GitHub này.
2. Mở lần chạy mới nhất của workflow **Build Unsigned IPA**.
3. Cuộn xuống mục **Artifacts** → tải **`QLDT-UTC-ipa`**.
4. Giải nén sẽ được file **`QLDT-UTC.ipa`**.

## Cách cài lên iPhone (miễn phí, không cần máy Mac)
1. Cài **Sideloadly** (Windows/macOS) hoặc **AltStore** trên máy tính.
2. Cắm iPhone vào máy tính qua cáp USB.
3. Kéo file `QLDT-UTC.ipa` vào **Sideloadly**, nhập Apple ID của bạn rồi bấm **Start**.
4. Trên iPhone: **Cài đặt → Cài đặt chung → Quản lý VPN & Thiết bị** → tin cậy Apple ID của bạn.
5. *(iOS 16+)* Bật **Chế độ nhà phát triển (Developer Mode)** trong **Cài đặt → Quyền riêng tư & Bảo mật**.

> Lưu ý: File `.ipa` này là bản **unsigned** (chưa ký). Sideloadly/AltStore sẽ tự ký bằng Apple ID của bạn (Apple ID thường có hạn 7 ngày, chỉ cần kết nối lại để gia hạn).
