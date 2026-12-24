using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.IO;

namespace WebDuLich
{
    public partial class ThemTour : System.Web.UI.Page
    {
        private readonly string connStr = ConfigurationManager.ConnectionStrings["QlTourDBConnectionString"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadDiaDiem();
            }
        }

        private void LoadDiaDiem()
        {
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                SqlDataAdapter da = new SqlDataAdapter("SELECT MDD, TenDiaDiem FROM DiaDiem", conn);
                DataTable dt = new DataTable();
                da.Fill(dt);

                ddlDiaDiem.DataSource = dt;
                ddlDiaDiem.DataTextField = "TenDiaDiem";
                ddlDiaDiem.DataValueField = "MDD";
                ddlDiaDiem.DataBind();
            }
        }

        protected void btnThem_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid) return;

            try
            {
                string fileName = "no_image.jpg";
                if (fuHinh.HasFile)
                {
                    fileName = Path.GetFileName(fuHinh.FileName);
                    string savePath = Server.MapPath("~/Hinh_Tour/" + fileName);
                    fuHinh.SaveAs(savePath);
                }

                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    string sql = @"INSERT INTO Tour (TenTour, ChuongTrinh, Songay, Dongia, MDD, Hinh)
                                   VALUES (@TenTour, @ChuongTrinh, @Songay, @Dongia, @MDD, @Hinh)";
                    SqlCommand cmd = new SqlCommand(sql, conn);
                    cmd.Parameters.AddWithValue("@TenTour", txtTenTour.Text.Trim());
                    cmd.Parameters.AddWithValue("@ChuongTrinh", txtChuongTrinh.Text.Trim());
                    cmd.Parameters.AddWithValue("@Songay", short.Parse(txtSoNgay.Text.Trim()));
                    cmd.Parameters.AddWithValue("@Dongia", int.Parse(txtDonGia.Text.Trim()));
                    cmd.Parameters.AddWithValue("@MDD", int.Parse(ddlDiaDiem.SelectedValue));
                    cmd.Parameters.AddWithValue("@Hinh", fileName);

                    conn.Open();
                    int result = cmd.ExecuteNonQuery();

                    if (result > 0)
                    {
                        lblThongBao.ForeColor = System.Drawing.Color.Green;
                        lblThongBao.Text = "Thêm mới tour thành công!";
                        txtTenTour.Text = "";
                        txtChuongTrinh.Text = "";
                        txtSoNgay.Text = "";
                        txtDonGia.Text = "";
                    }
                    else
                    {
                        lblThongBao.ForeColor = System.Drawing.Color.Red;
                        lblThongBao.Text = "Thêm mới tour thất bại!";
                    }
                }
            }
            catch (Exception ex)
            {
                lblThongBao.ForeColor = System.Drawing.Color.Red;
                lblThongBao.Text = "Lỗi khi thêm tour: " + ex.Message;
            }
        }
    }
}