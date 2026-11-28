using System;
using System.Configuration;
using System.Windows.Forms;

namespace De01QLNhanSu
{
    public partial class frmQuanLyNhanVien : Form
    {
        // Chuoi ket noi lay tu App.config
        string connStr = ConfigurationManager.ConnectionStrings["QLNhanSu"].ConnectionString;

        public frmQuanLyNhanVien()
        {
            InitializeComponent();
        }

        // ================= NAP DU LIEU =================
        private void frmQuanLyNhanVien_Load(object sender, EventArgs e)
        {
            // TODO: load ComboBox PhongBan (DisplayMember = TenPB, ValueMember = MaPB)
            // TODO: load DataGridView (JOIN PhongBan, cot Luong = HeSoLuong * 2340000)
        }

        // ================= CHON DONG TREN LUOI =================
        private void dgvNhanVien_CellClick(object sender, DataGridViewCellEventArgs e)
        {
            // TODO: do du lieu dong dang chon len cac o nhap, txtMaNV.ReadOnly = true
        }

        // ================= THEM (Alt+T) =================
        private void btnThem_Click(object sender, EventArgs e)
        {
            // TODO: validate -> insert bang SqlParameter -> thong bao -> load lai luoi
        }

        // ================= SUA (Alt+S) =================
        private void btnSua_Click(object sender, EventArgs e)
        {
            // TODO: da chon dong -> update -> load lai luoi
        }

        // ================= XOA (Alt+X) =================
        private void btnXoa_Click(object sender, EventArgs e)
        {
            // TODO: da chon dong -> MessageBox Yes/No -> delete
        }

        // ================= LAM MOI (Alt+L) =================
        private void btnLamMoi_Click(object sender, EventArgs e)
        {
            // TODO: xoa trang cac o nhap, txtMaNV.ReadOnly = false
        }

        // ================= THONG KE (Alt+K) =================
        private void btnThongKe_Click(object sender, EventArgs e)
        {
            // TODO: mo Form 2 dang hop thoai
            // using (frmThongKe f = new frmThongKe()) { f.ShowDialog(); }
        }

        // ================= THOAT (Alt+H) =================
        private void btnThoat_Click(object sender, EventArgs e)
        {
            // TODO: hoi "Ban co muon thoat khong?" Yes/No
        }
    }
}
