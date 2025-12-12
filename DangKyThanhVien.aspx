<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="DangKyThanhVien.aspx.cs" Inherits="Lab_02.DangKyThanhVien" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Đăng ký thành viên</title>
    <style type="text/css">
        body {
            font-family: Arial, Helvetica, sans-serif;
            background-color: #ffffff;
        }

        .outer {
            width: 900px;
            border: 1px solid #b3a0c6;
            border-collapse: collapse;
            margin: 10px auto;
            background-color: #fff;
        }

        .outer th {
            background-color: #d9c7e6;
            color: #7d2f94;
            padding: 8px;
            text-align: center;
            font-size: 20px;
        }

        .inner {
            width: 100%;
            border-collapse: collapse;
        }

        .inner th {
            background-color: #e8dcf3;
            color: #7d2f94;
            padding: 6px;
            text-align: center;
            font-size: 14px;
        }

        .inner td {
            padding: 4px;
            vertical-align: middle;
        }

        .label {
            width: 140px;
            color: #000;
        }

        .section {
            margin-top: 6px;
        }

        .summaryTitle {
            background-color: #e8dcf3;
            color: #7d2f94;
            padding: 6px;
            font-weight: bold;
            text-align: center;
            border: 1px solid #b3a0c6;
        }

        .summaryPanel {
            padding: 6px 12px;
            height: 501px;
        }

        .actions {
            text-align: left;
            padding: 8px 0;
        }

        .validators {
            color: red;
            font-size: 12px;
            margin-top: 20px;
        }
        .auto-style1 {
            width: 140px;
            color: #000;
            height: 40px;
        }
        .auto-style2 {
            height: 40px;
        }
        </style>
</head>
<body>
    <form id="form1" runat="server">
        <table class="outer">
            <tr>
                <th colspan="2">Hồ sơ đăng ký</th>
            </tr>
            <tr>
                <td style="width: 60%; vertical-align: top;">
                    <table class="inner">
                        <tr>
                            <th colspan="2">Thông tin đăng nhập</th>
                        </tr>
                        <tr>
                            <td class="label">Tên đăng nhập</td>
                            <td>
                                <asp:TextBox ID="txtTenDangNhap" runat="server" MaxLength="16"></asp:TextBox>
                            </td>
                        </tr>
                        <tr>
                            <td class="label">Mật khẩu</td>
                            <td>
                                <asp:TextBox ID="txtMatKhau" runat="server" TextMode="Password"></asp:TextBox>
                            </td>
                        </tr>
                        <tr>
                            <td class="label">Nhập lại mật khẩu</td>
                            <td>
                                <asp:TextBox ID="txtNhapLaiMatKhau" runat="server" TextMode="Password"></asp:TextBox>
                            </td>
                        </tr>
                    </table>

                    <table class="inner section">
                        <tr>
                            <th colspan="2">Thông tin cá nhân</th>
                        </tr>
                        <tr>
                            <td class="label">Họ tên khách hàng</td>
                            <td>
                                <asp:TextBox ID="txtHoTen" runat="server"></asp:TextBox>
                            </td>
                        </tr>
                        <tr>
                            <td class="label">Ngày sinh</td>
                            <td>
                                <asp:DropDownList ID="ddlNgay" runat="server" Width="60px">
                                    <asp:ListItem Value="">-Ngày-</asp:ListItem>
                                </asp:DropDownList>
                                <asp:DropDownList ID="ddlThang" runat="server" Width="60px">
                                    <asp:ListItem Value="">-Tháng-</asp:ListItem>
                                </asp:DropDownList>
                                <asp:DropDownList ID="ddlNam" runat="server" Width="80px">
                                    <asp:ListItem Value="">-Năm-</asp:ListItem>
                                </asp:DropDownList>
                            </td>
                        </tr>
                        <tr>
                            <td class="label">Email</td>
                            <td>
                                <asp:TextBox ID="txtEmail" runat="server"></asp:TextBox>
                            </td>
                        </tr>
                        <tr>
                            <td class="label">Thu nhập</td>
                            <td>
                                <asp:TextBox ID="txtThuNhap" runat="server"></asp:TextBox>
                            </td>
                        </tr>
                        <tr>
                            <td class="label">Giới tính</td>
                            <td>
                                <asp:CheckBox ID="chkNamNu" runat="server" Text="Nam" />
                            </td>
                        </tr>
                        <tr>
                            <td class="label">Địa chỉ</td>
                            <td>
                                <asp:TextBox ID="txtDiaChi" runat="server" TextMode="MultiLine" Rows="2"></asp:TextBox>
                            </td>
                        </tr>
                        <tr>
                            <td class="auto-style1">Điện thoại</td>
                            <td class="auto-style2">
                                <asp:TextBox ID="txtDienThoai" runat="server"></asp:TextBox>
                            </td>
                        </tr>
                    </table>
                    <div class="actions">
                        <asp:Button ID="btnDangKy" runat="server" Text="Đăng ký" OnClick="btnDangKy_Click" Height="34px" style="margin-left: 213px" Width="141px" />
                    </div>
                </td>
                <td style="vertical-align: top; width: 40%; border-left: 1px solid #b3a0c6;">
                    <div class="summaryTitle">Hồ sơ khách hàng</div>
                    <div class="summaryPanel">
                        <asp:Panel ID="pnlThongTinKhachHang" runat="server" Visible="false">
                            <ul>
                                <li>Họ tên khách hàng: <asp:Label ID="lblHoTenOutput" runat="server" /></li>
                                <li>Tên đăng nhập: <asp:Label ID="lblTenDNOutput" runat="server" /></li>
                                <li>Mật khẩu: <asp:Label ID="lblMatKhauOutput" runat="server" /></li>
                                <li>Ngày sinh: <asp:Label ID="lblNgaySinhOutput" runat="server" /></li>
                                <li>Giới tính: <asp:Label ID="lblGioiTinhOutput" runat="server" /></li>
                                <li>Email: <asp:Label ID="lblEmailOutput" runat="server" /></li>
                                <li>Địa chỉ: <asp:Label ID="lblDiaChiOutput" runat="server" /></li>
                                <li>Điện thoại: <asp:Label ID="lblDienThoaiOutput" runat="server" /></li>
                            </ul>
                        </asp:Panel>
                    </div>
                </td>
            </tr>
        </table>
    </form>
</body>
</html>
