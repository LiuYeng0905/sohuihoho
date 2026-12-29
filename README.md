# Sổ Hụi

Ứng dụng sổ hụi dạng web, tối ưu cho điện thoại.

## Chạy ứng dụng
- Mở GitHub Pages sau khi bật Pages cho repository.
- Trang chính: `index.html`.
- File nguồn gốc: `Sổ Hụi.html`.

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

## Lưu ý
- Khi đăng ký, nếu Supabase yêu cầu xác nhận email, hãy mở email xác nhận trước khi đăng nhập.
- Nên sao lưu JSON định kỳ.
