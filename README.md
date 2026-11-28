# De01 – Quản lý nhân sự (WinForms C#)

Khung project cho đề thi thực hành **Lập trình ứng dụng Windows**: giao diện đã dựng sẵn, đặt tên control theo quy ước, chỉ còn phần code bên trong.

## Chạy lần đầu

1. Mở SSMS, chạy `De01_QLNhanSu.sql` (ở thư mục ngoài) để tạo CSDL `QLNhanSu`.
2. Mở `De01QLNhanSu.sln` bằng Visual Studio 2019/2022.
3. Kiểm tra chuỗi kết nối trong `App.config` – sửa `Data Source=.` thành `.\SQLEXPRESS` nếu máy dùng SQL Express.
4. F5 để chạy (form sẽ trống vì chưa có code xử lý).

## Các form

| Form | Nội dung |
|---|---|
| `frmQuanLyNhanVien` | Form 1 – Quản lý nhân viên (5đ) |
| `frmThongKe` | Form 2 – Tìm kiếm và thống kê (2.5đ) |
| `frmBaoCao` | Form hiển thị báo cáo (2.5đ) |

## Control đã đặt tên

- Form 1: `txtMaNV`, `txtHoTen`, `rdoNam`, `rdoNu`, `dtpNgaySinh`, `cboPhongBan`, `txtHeSoLuong`, `dtpNgayVaoLam`, `dgvNhanVien`, `btnThem`, `btnSua`, `btnXoa`, `btnLamMoi`, `btnThongKe`, `btnThoat`
- Form 2: `cboPhongBan`, `cboGioiTinh`, `btnTimKiem`, `dgvNhanVien`, `grpThongKe` (`lblSoNV`, `lblTongLuong`, `lblHeSoMax`), `btnXuatBaoCao`, `btnDong`

Các event đã được nối sẵn với hàm rỗng có ghi `// TODO` – chỉ cần viết code vào trong.
