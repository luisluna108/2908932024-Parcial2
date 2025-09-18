<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="CategoriaProductoForm.aspx.cs" Inherits="_2908932024_Parcial2.CategoriaProducto" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <asp:Repeater ID="Repeater1" runat="server">
            <HeaderTemplate>
                <h3>Categorías de Productos</h3>
                <table border="1">
                    <tr>
                        <th>Nombre</th>
                        <th>GUID</th>
                    </tr>
            </HeaderTemplate>
            <ItemTemplate>
                <tr>
                    <td><%# Eval("Name") %></td>
                    <td><%# Eval("rowguid") %></td>
                </tr>
            </ItemTemplate>
            <FooterTemplate>
                </table>
   
            </FooterTemplate>
        </asp:Repeater>

        <asp:Literal ID="Literal1" runat="server"></asp:Literal>
        <asp:SqlDataSource ID="SqlDataSource1" runat="server"></asp:SqlDataSource>
    </form>
</body>
</html>
