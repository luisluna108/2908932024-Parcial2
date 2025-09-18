<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ClientesForm.aspx.cs" Inherits="_2908932024_Parcial2.ClientesForm" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
        </div>
        <asp:FormView ID="FormView1" runat="server" CellPadding="4" DataSourceID="SqlDataSource1" ForeColor="#333333">
            <EditItemTemplate>
                EnglishProductName:
                <asp:TextBox ID="EnglishProductNameTextBox" runat="server" Text='<%# Eval("EnglishProductName") %>' />
                <br />
                EnglishProductSubcategoryName:
                <asp:TextBox ID="EnglishProductSubcategoryNameTextBox" runat="server" Text='<%# Eval("EnglishProductSubcategoryName") %>' />
                <br />
                <asp:LinkButton ID="UpdateButton" runat="server" CausesValidation="True" CommandName="Update" Text="Actualizar" />
&nbsp;<asp:LinkButton ID="UpdateCancelButton" runat="server" CausesValidation="False" CommandName="Cancel" Text="Cancelar" />
            </EditItemTemplate>
            <FooterStyle BackColor="#990000" Font-Bold="True" ForeColor="White" />
            <HeaderStyle BackColor="#990000" Font-Bold="True" ForeColor="White" />
            <InsertItemTemplate>
                EnglishProductName:
                <asp:TextBox ID="EnglishProductNameTextBox" runat="server" Text='<%# Eval("EnglishProductName") %>' />
                <br />
                EnglishProductSubcategoryName:
                <asp:TextBox ID="EnglishProductSubcategoryNameTextBox" runat="server" Text='<%# Eval("EnglishProductSubcategoryName") %>' />
                <br />
                <asp:LinkButton ID="InsertButton" runat="server" CausesValidation="True" CommandName="Insert" Text="Insertar" />
&nbsp;<asp:LinkButton ID="InsertCancelButton" runat="server" CausesValidation="False" CommandName="Cancel" Text="Cancelar" />
            </InsertItemTemplate>
            <ItemTemplate>
                EnglishProductName:
                <asp:Label ID="EnglishProductNameLabel" runat="server" Text='<%# Eval("EnglishProductName") %>' />
                <br />
                EnglishProductSubcategoryName:
                <asp:Label ID="EnglishProductSubcategoryNameLabel" runat="server" Text='<%# Eval("EnglishProductSubcategoryName") %>' />
                <br />
            </ItemTemplate>
            <PagerStyle BackColor="#FFCC66" ForeColor="#333333" HorizontalAlign="Center" />
            <RowStyle BackColor="#FFFBD6" ForeColor="#333333" />
        </asp:FormView>
        <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:AdventureWorksDW2022ConnectionString %>" SelectCommand="SELECT p.EnglishProductName, s.EnglishProductSubcategoryName FROM DimProduct AS p INNER JOIN DimProductSubcategory AS s ON p.ProductSubcategoryKey = s.ProductSubcategoryKey WHERE (p.ProductKey = @ProductKey)">
            <SelectParameters>
                        <asp:QueryStringParameter Name="ProductKey" QueryStringField="ProductKey" Type="Int32" DefaultValue="1" />
            </SelectParameters>
        </asp:SqlDataSource>
    </form>
</body>
</html>
