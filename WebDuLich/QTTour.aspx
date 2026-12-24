<%@ Page Title="Quản trị tour" Language="C#" MasterPageFile="~/Layout.Master" AutoEventWireup="true" CodeBehind="QTTour.aspx.cs" Inherits="WebDuLich.QTTour" %>

<asp:Content ID="Content1" ContentPlaceHolderID="NoiDung" runat="server">
    <h2>Trang quản trị tour</h2>
    <hr />

    <div class="row mb-3 align-items-center">
        <div class="col-md-8 form-inline">
            <label class="mr-2 font-weight-bold">Tên Tour</label>
            <asp:TextBox ID="txtTenTour" runat="server" CssClass="form-control mr-2" Width="300px" placeholder="Nhập tên tour..."></asp:TextBox>
            <asp:Button ID="btnTraCuu" runat="server" Text="Tra cứu" CssClass="btn btn-info" OnClick="btnTraCuu_Click" />
        </div>
        <div class="col-md-4 text-right">
            <a href="ThemTour.aspx" class="btn btn-primary">Thêm Tour Mới</a>
        </div>
    </div>

    <asp:Label ID="lblThongBao" runat="server" CssClass="text-danger font-weight-bold d-block mb-2" Visible="false"></asp:Label>

    <asp:GridView ID="gvTour" runat="server"
        AutoGenerateColumns="False"
        DataKeyNames="MaTour"
        AllowPaging="True" PageSize="5"
        CssClass="table table-bordered table-hover bg-white"
        HeaderStyle-BackColor="#5C7696" HeaderStyle-ForeColor="White"
        OnPageIndexChanging="gvTour_PageIndexChanging"
        OnRowEditing="gvTour_RowEditing"
        OnRowCancelingEdit="gvTour_RowCancelingEdit"
        OnRowUpdating="gvTour_RowUpdating"
        OnRowDeleting="gvTour_RowDeleting">

        <Columns>
            <%-- Tên tour (ReadOnly để không sửa tên tour) --%>
            <asp:BoundField DataField="TenTour" HeaderText="Tên tour" ReadOnly="True" ItemStyle-VerticalAlign="Middle" />

            <%-- Hình ảnh --%>
            <asp:TemplateField HeaderText="Hình ảnh" ItemStyle-HorizontalAlign="Center" ItemStyle-Width="200px">
                <ItemTemplate>
                    <img src='<%# ResolveUrl("~/Hinh_Tour/" + Eval("Hinh")) %>' alt="Hình tour" style="width: 180px; height: 100px; object-fit: cover;" />
                </ItemTemplate>
            </asp:TemplateField>

            <%-- Đơn giá (Cho phép sửa) --%>
            <asp:TemplateField HeaderText="Đơn giá" ItemStyle-VerticalAlign="Middle">
                <ItemTemplate>
                    <%# Eval("Dongia", "{0:#,##0} đồng") %>
                </ItemTemplate>
                <EditItemTemplate>
                    <asp:TextBox ID="txtEditDonGia" runat="server" Text='<%# Bind("Dongia") %>' CssClass="form-control" Width="130px"></asp:TextBox>
                </EditItemTemplate>
            </asp:TemplateField>

            <%-- Số ngày (Cho phép sửa) --%>
            <asp:TemplateField HeaderText="Số ngày" ItemStyle-VerticalAlign="Middle" ItemStyle-HorizontalAlign="Center">
                <ItemTemplate>
                    <%# Eval("Songay") %>
                </ItemTemplate>
                <EditItemTemplate>
                    <asp:TextBox ID="txtEditSoNgay" runat="server" Text='<%# Bind("Songay") %>' CssClass="form-control" Width="70px"></asp:TextBox>
                </EditItemTemplate>
            </asp:TemplateField>

            <%-- Nút Sửa / Xóa --%>
            <asp:TemplateField ItemStyle-VerticalAlign="Middle" ItemStyle-HorizontalAlign="Center" ItemStyle-Width="160px">
                <ItemTemplate>
                    <asp:LinkButton ID="btnEdit" runat="server" CommandName="Edit" CssClass="btn btn-success btn-sm mr-1">Sửa</asp:LinkButton>
                    <asp:LinkButton ID="btnDelete" runat="server" CommandName="Delete" CssClass="btn btn-danger btn-sm"
                        OnClientClick="return confirm('Bạn có chắc chắn muốn xóa tour này không?');">Xóa</asp:LinkButton>
                </ItemTemplate>
                <EditItemTemplate>
                    <asp:LinkButton ID="btnUpdate" runat="server" CommandName="Update" CssClass="btn btn-primary btn-sm mr-1">Update</asp:LinkButton>
                    <asp:LinkButton ID="btnCancel" runat="server" CommandName="Cancel" CssClass="btn btn-secondary btn-sm">Cancel</asp:LinkButton>
                </EditItemTemplate>
            </asp:TemplateField>
        </Columns>

        <PagerStyle HorizontalAlign="Center" CssClass="p-2" />
    </asp:GridView>
</asp:Content>