<%@ Page Title="Thêm mới tour" Language="C#" MasterPageFile="~/Layout.Master" AutoEventWireup="true" CodeBehind="ThemTour.aspx.cs" Inherits="WebDuLich.ThemTour" %>

<asp:Content ID="Content1" ContentPlaceHolderID="NoiDung" runat="server">
    <div class="card">
        <div class="card-header bg-dark text-white font-weight-bold">
            THÊM MỚI TOUR
        </div>
        <div class="card-body">
            <div class="form-group">
                <label class="font-weight-bold">Địa điểm</label>
                <asp:DropDownList ID="ddlDiaDiem" runat="server" CssClass="form-control" Width="350px"></asp:DropDownList>
            </div>

            <div class="form-group">
                <label class="font-weight-bold">Tên tour</label>
                <asp:TextBox ID="txtTenTour" runat="server" CssClass="form-control" Width="450px"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvTenTour" runat="server"
                    ControlToValidate="txtTenTour"
                    ErrorMessage="Tên tour không được rỗng!"
                    ForeColor="Red" Display="Dynamic" />
            </div>

            <div class="form-group">
                <label class="font-weight-bold">Chương trình</label>
                <asp:TextBox ID="txtChuongTrinh" runat="server" TextMode="MultiLine" Rows="5" CssClass="form-control"></asp:TextBox>
            </div>

            <div class="form-row align-items-start">
                <div class="form-group col-md-3">
                    <label class="font-weight-bold">Số ngày</label>
                    <asp:TextBox ID="txtSoNgay" runat="server" CssClass="form-control"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvSoNgay" runat="server"
                        ControlToValidate="txtSoNgay"
                        ErrorMessage="Số ngày không được rỗng!"
                        ForeColor="Red" Display="Dynamic" />
                    <asp:CompareValidator ID="cvSoNgay" runat="server"
                        ControlToValidate="txtSoNgay"
                        Operator="GreaterThanEqual" ValueToCompare="0" Type="Integer"
                        ErrorMessage="Số ngày phải là số >= 0!"
                        ForeColor="Red" Display="Dynamic" />
                </div>

                <div class="form-group col-md-4">
                    <label class="font-weight-bold">Đơn giá</label>
                    <asp:TextBox ID="txtDonGia" runat="server" CssClass="form-control"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvDonGia" runat="server"
                        ControlToValidate="txtDonGia"
                        ErrorMessage="Đơn giá không được rỗng!"
                        ForeColor="Red" Display="Dynamic" />
                    <asp:CompareValidator ID="cvDonGia" runat="server"
                        ControlToValidate="txtDonGia"
                        Operator="GreaterThanEqual" ValueToCompare="0" Type="Integer"
                        ErrorMessage="Đơn giá phải là số >= 0!"
                        ForeColor="Red" Display="Dynamic" />
                </div>
            </div>

            <div class="form-group">
                <label class="font-weight-bold">Hình đại diện</label><br />
                <asp:FileUpload ID="fuHinh" runat="server" />
            </div>

            <div class="form-group mt-3">
                <asp:Button ID="btnThem" runat="server" Text="Thêm" CssClass="btn btn-primary" OnClick="btnThem_Click" />
            </div>

            <asp:Label ID="lblThongBao" runat="server" Font-Bold="true"></asp:Label>
        </div>
    </div>
</asp:Content>