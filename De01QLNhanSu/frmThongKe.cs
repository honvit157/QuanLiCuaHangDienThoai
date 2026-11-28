using System;
using System.Configuration;
using System.Windows.Forms;

namespace De01QLNhanSu
{
    public partial class frmThongKe : Form
    {
        string connStr = ConfigurationManager.ConnectionStrings["QLNhanSu"].ConnectionString;

        public frmThongKe()
        {
            InitializeComponent();
        }

        private void frmThongKe_Load(object sender, EventArgs e)
        {
            // TODO: ComboBox PhongBan co them muc "Tat ca" o dau va chon san
            // TODO: ComboBox GioiTinh = Tat ca / Nam / Nu, chon "Tat ca"
            // TODO: hien thi toan bo nhan vien
        }

        private void btnTimKiem_Click(object sender, EventArgs e)
        {
            // TODO: loc theo phong ban AND gioi tinh, khong co thi bao "Khong tim thay du lieu phu hop"
        }

        private void btnXuatBaoCao_Click(object sender, EventArgs e)
        {
            // TODO: luoi rong -> "Khong co du lieu de xuat bao cao"
            //       nguoc lai mo frmBaoCao, truyen ket qua dang loc
        }

        private void btnDong_Click(object sender, EventArgs e)
        {
            this.Close();
        }
    }
}
