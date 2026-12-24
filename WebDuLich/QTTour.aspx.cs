using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace WebDuLich
{
    public partial class QTTour : System.Web.UI.Page
    {
        private readonly string connStr = ConfigurationManager.ConnectionStrings["QlTourDBConnectionString"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadData();
            }
        }

        private void LoadData(string keyword = "")
        {
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string sql = "SELECT MaTour, TenTour, Songay, Dongia, Hinh FROM Tour";
                if (!string.IsNullOrWhiteSpace(keyword))
                {
                    sql += " WHERE TenTour LIKE @TenTour";
                }

                SqlCommand cmd = new SqlCommand(sql, conn);
                if (!string.IsNullOrWhiteSpace(keyword))
                {
                    cmd.Parameters.AddWithValue("@TenTour", "%" + keyword.Trim() + "%");
                }

                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);

                gvTour.DataSource = dt;
                gvTour.DataBind();

                if (dt.Rows.Count == 0)
                {
                    lblThongBao.Text = "Không có tour thỏa điều kiện";
                    lblThongBao.Visible = true;
                }
                else
                {
                    lblThongBao.Visible = false;
                }
            }
        }

        protected void btnTraCuu_Click(object sender, EventArgs e)
        {
            gvTour.PageIndex = 0;
            LoadData(txtTenTour.Text);
        }

        protected void gvTour_PageIndexChanging(object sender, GridViewPageEventArgs e)
        {
            gvTour.PageIndex = e.NewPageIndex;
            LoadData(txtTenTour.Text);
        }

        protected void gvTour_RowEditing(object sender, GridViewEditEventArgs e)
        {
            gvTour.EditIndex = e.NewEditIndex;
            LoadData(txtTenTour.Text);
        }

        protected void gvTour_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
        {
            gvTour.EditIndex = -1;
            LoadData(txtTenTour.Text);
        }

        protected void gvTour_RowUpdating(object sender, GridViewUpdateEventArgs e)
        {
            int maTour = Convert.ToInt32(gvTour.DataKeys[e.RowIndex].Value);
            GridViewRow row = gvTour.Rows[e.RowIndex];

            TextBox txtDonGia = (TextBox)row.FindControl("txtEditDonGia");
            TextBox txtSoNgay = (TextBox)row.FindControl("txtEditSoNgay");

            int donGia = int.Parse(txtDonGia.Text.Trim());
            short soNgay = short.Parse(txtSoNgay.Text.Trim());

            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string sql = "UPDATE Tour SET Dongia = @Dongia, Songay = @Songay WHERE MaTour = @MaTour";
                SqlCommand cmd = new SqlCommand(sql, conn);
                cmd.Parameters.AddWithValue("@Dongia", donGia);
                cmd.Parameters.AddWithValue("@Songay", soNgay);
                cmd.Parameters.AddWithValue("@MaTour", maTour);

                conn.Open();
                cmd.ExecuteNonQuery();
            }

            gvTour.EditIndex = -1;
            LoadData(txtTenTour.Text);
        }

        protected void gvTour_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            int maTour = Convert.ToInt32(gvTour.DataKeys[e.RowIndex].Value);

            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string sql = "DELETE FROM Tour WHERE MaTour = @MaTour";
                SqlCommand cmd = new SqlCommand(sql, conn);
                cmd.Parameters.AddWithValue("@MaTour", maTour);

                conn.Open();
                cmd.ExecuteNonQuery();
            }

            LoadData(txtTenTour.Text);
        }

        protected void gvTour_SelectedIndexChanged(object sender, EventArgs e)
        {

        }
    }
}