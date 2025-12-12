using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Lab_02
{
    public partial class DangKyThanhVien : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadNgayThangNam();
            }
        }

        private void LoadNgayThangNam()
        {
            for (int i = 1; i <= 31; i++)
            {
                ddlNgay.Items.Add(new ListItem(i.ToString(), i.ToString()));
            }

            for (int i = 1; i <= 12; i++)
            {
                ddlThang.Items.Add(new ListItem(i.ToString(), i.ToString()));
            }

            for (int i = 1900; i <= 2005; i++)
            {
                ddlNam.Items.Add(new ListItem(i.ToString(), i.ToString()));
            }
        }

        protected void btnDangKy_Click(object sender, EventArgs e)
        {
            lblHoTenOutput.Text = txtHoTen.Text.Trim();
            lblTenDNOutput.Text = txtTenDangNhap.Text.Trim();
            lblMatKhauOutput.Text = txtMatKhau.Text.Trim();
            lblNgaySinhOutput.Text = string.Format("{0}/{1}/{2}", ddlNgay.SelectedValue, ddlThang.SelectedValue, ddlNam.SelectedValue);
            lblGioiTinhOutput.Text = chkNamNu.Checked ? "Nam" : "Nữ";
            lblEmailOutput.Text = txtEmail.Text.Trim();
            lblDiaChiOutput.Text = txtDiaChi.Text.Trim();
            lblDienThoaiOutput.Text = txtDienThoai.Text.Trim();

            pnlThongTinKhachHang.Visible = true;
        }
    }
}