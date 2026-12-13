# AMINA — Thư viện truyện cá nhân

AMINA là website đăng, quản lý và đọc truyện trên nhiều thiết bị. Giao diện lấy cảm hứng từ ảnh mẫu: nền xanh xám, điểm nhấn hồng, thẻ truyện ngang có ảnh bìa và phần giới thiệu. Có chế độ sáng/tối, tìm kiếm, lọc thể loại, trang chi tiết, danh sách chương và trình đọc.

## Công nghệ

- Next.js 14 + React + TypeScript.
- GitHub để lưu mã nguồn; GitHub Actions tự build và triển khai GitHub Pages.
- Supabase Auth để đăng nhập quản trị.
- Supabase Database để lưu tác phẩm và chương.
- Supabase Storage để lưu ảnh bìa.

## Chạy thử trên máy

Yêu cầu Node.js 20 trở lên.

```bash
npm install
cp .env.example .env.local
```

Điền thông tin Supabase vào `.env.local`, sau đó:

```bash
npm run dev
```

Mở `http://localhost:3000`.

## Thiết lập Supabase

1. Tạo một project tại https://supabase.com/.
2. Mở **SQL Editor**, dán toàn bộ nội dung `supabase/schema.sql` và chạy.
3. Mở **Authentication → Users → Add user** để tạo tài khoản quản trị bằng email và mật khẩu.
4. Sao chép UUID của tài khoản vừa tạo. Trong SQL Editor chạy lệnh sau, thay UUID mẫu bằng UUID thật:

```sql
insert into public.admins (user_id)
values ('00000000-0000-0000-0000-000000000000');
```

5. Trong **Project Settings → API**, sao chép Project URL và anon/publishable key.
6. Tạo `.env.local` từ `.env.example`, điền hai giá trị này. Không dùng `service_role` key ở trình duyệt.
7. Trong **Authentication → URL Configuration**, đặt Site URL là `https://khuongthian04-afk.github.io/Amina/` và thêm URL này vào Redirect URLs.

## Đưa mã nguồn lên GitHub

Repository hiện dùng: `https://github.com/khuongthian04-afk/Amina`.

1. Giải nén thư mục dự án.
2. Đưa toàn bộ nội dung bên trong thư mục `amina` lên nhánh `main` của repository (không đẩy thư mục ZIP).
3. Vào **Settings → Secrets and variables → Actions → New repository secret**.
4. Tạo hai secrets:
   - `NEXT_PUBLIC_SUPABASE_URL`
   - `NEXT_PUBLIC_SUPABASE_ANON_KEY`
5. Vào **Settings → Pages**, chọn **GitHub Actions** ở mục Build and deployment.
6. Mỗi lần push lên `main`, workflow `.github/workflows/deploy.yml` sẽ build và triển khai website.

Địa chỉ website sau khi triển khai: `https://khuongthian04-afk.github.io/Amina/`.

## Chức năng hiện có

- Trang thư viện dạng thẻ ngang, tương thích màn hình điện thoại.
- Tìm kiếm theo tên truyện, tác giả và phần giới thiệu; lọc theo nhóm truyện.
- Chuyển chế độ sáng/tối và lưu lựa chọn trên trình duyệt.
- Trang giới thiệu truyện và danh sách chương.
- Trình đọc có chỉnh cỡ chữ, giãn dòng, chuyển chương trước/sau.
- Khu vực quản trị có đăng nhập, tạo/chỉnh sửa tác phẩm, tải ảnh bìa, soạn chương bằng trình soạn thảo định dạng và nhập nội dung từ Word `.docx`.
- Có thể lưu bản nháp hoặc công khai tác phẩm/chương.
- Dữ liệu truyện và chương được lưu trên Supabase nên có thể truy cập từ nhiều thiết bị qua website.

## Lưu ý

- Tiến độ đọc hiện được lưu trong local storage của trình duyệt, chưa đồng bộ giữa các thiết bị.
- Bản xem trước khi chưa cấu hình Supabase dùng dữ liệu minh họa; đăng nhập và lưu dữ liệu thật cần cấu hình Supabase.
- GitHub Pages chỉ lưu phần giao diện tĩnh. Dữ liệu, xác thực và ảnh được cung cấp bởi Supabase.
- Không đưa `service_role` key hoặc secret key vào mã nguồn, biến `NEXT_PUBLIC_*` hay trình duyệt. RLS trong `supabase/schema.sql` giới hạn quyền đọc/ghi.
- Cần chạy thử build và kiểm tra cấu hình Supabase trước khi sử dụng chính thức.
