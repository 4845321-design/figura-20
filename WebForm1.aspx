<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="WebForm1.aspx.cs" Inherits="Figura20.WebForm1" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title>Product List</title>
</head>

<body>

    <form id="form1" runat="server">

        <div>

            <asp:SqlDataSource 
                runat="server" 
                ID="sdsListBoxProduct"
                ConnectionString="<%$ ConnectionStrings:SportsPlay %>"
                SelectCommand="SELECT ProductID, Product 
                               FROM Product 
                               ORDER BY Product">
            </asp:SqlDataSource>

            <asp:Label 
                runat="server" 
                Text="Product List">
            </asp:Label>

            <br /><br />

            <asp:ListBox 
                runat="server" 
                ID="libProduct"
                DataSourceID="sdsListBoxProduct"
                DataTextField="Product"
                DataValueField="ProductID"
                Rows="7">
            </asp:ListBox>

            <br /><br />

            <asp:Label 
                runat="server" 
                Text="4845321">
            </asp:Label>

        </div>

    </form>

</body>
</html>
