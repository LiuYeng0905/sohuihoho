# Sổ Hụi

Ứng dụng sổ hụi dạng web, tối ưu cho điện thoại.

## Xuất bản bằng GitHub Pages
1. Mở **Settings → Pages** của repository.
2. Ở **Build and deployment**, chọn **Deploy from a branch**.
3. Chọn branch `main`, thư mục `/(root)`, rồi nhấn **Save**.
4. Sau khi GitHub Pages hoàn tất triển khai, trang web có địa chỉ:
   `https://liuyeng0905.github.io/sohuihoho/`

## Cấu hình xác nhận email Supabase
Trong Supabase Dashboard, mở **Authentication → URL Configuration**:
- Site URL: `https://liuyeng0905.github.io/sohuihoho`
- Redirect URLs: thêm `https://liuyeng0905.github.io/sohuihoho/**`

Cần cấu hình URL trước khi thử đăng ký và xác nhận email.

## Lưu trữ và tài khoản
- Supabase project: `so-hui`.
- Dữ liệu lưu trong bảng `public.app_records`.
- Mỗi bản ghi gắn với `auth.users.id`; Row Level Security giới hạn người dùng chỉ truy cập dữ liệu của chính tài khoản đó.
- Frontend chỉ sử dụng Supabase publishable key. Không đưa service-role/secret key vào trình duyệt.

## Chức năng
- Quản lý dây hụi và hội viên.
- Ghi khui hụi, đóng tiền, tiền hốt và công nợ.
- Theo dõi thu chi và dòng tiền.
- Xuất Excel; sao lưu và khôi phục JSON.
- Đồng bộ thay đổi giữa các thiết bị khi cùng đăng nhập.

## Lưu ý
- Khi đăng ký, nếu Supabase yêu cầu xác nhận email, hãy mở email xác nhận trước khi đăng nhập.
- Nên sao lưu JSON định kỳ.
- Dữ liệu đang lưu trong phiên bản Claude cũ không tự chuyển sang Supabase. Hãy xuất JSON từ phiên bản cũ và dùng chức năng **Khôi phục từ file sao lưu** trong phiên bản mới nếu cần chuyển dữ liệu.
