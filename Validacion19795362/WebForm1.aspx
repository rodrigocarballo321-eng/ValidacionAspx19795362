<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="WebForm1.aspx.cs" Inherits="Validacion19795362.WebForm1" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <title></title>
</head>
<body>

    <form id="form1" runat="server">
        <div>
        
        <h1>EJEMPLO 1</h1>
        <asp:Label runat="server" Font-Bold="true" Text="Price" /><br />
        <asp:TextBox runat="server" ID="txtPrice" />
        <asp:RequiredFieldValidator runat="server" ControlToValidate="txtPrice"
         Display="Dynamic" ForeColor="Red" SetFocusOnError="true"
         Text=" * Price is a required field. Please enter a price." /><br />
        <asp:Button runat="server" ID="btnSave" OnClick="btnSave_Click" Text="Save" />

        </div>

        <div>
        <h1>EJEMPLO 2</h1>
        <asp:Label runat="server" Font-Bold="true" Text="Reorder Level " /><br />
        <asp:TextBox runat="server" ID="txtReorderLevel" />
        <asp:CompareValidator runat="server" ControlToValidate="txtReorderLevel"
         Display="Dynamic" ForeColor="Red" Operator="GreaterThanEqual"
         SetFocusOnError="true" Text=" * Reorder level must be greater than or equal to 0. Please enter a valid reorder level."
         Type="Integer" ValueToCompare="0" /><br />

         <asp:Button runat="server" ID="Button1" OnClick="btnSave_Click" Text="Save" />
        </div>

        <div>
        <h1>EJEMPLO 3 - CATEGORIA</h1>
        <asp:Label runat="server" Font-Bold="true" Text="Category" /><br />
        <asp:TextBox runat="server" ID="txtCategory" />
        <asp:CustomValidator runat="server" ID="cuvCategory" ControlToValidate="txtCategory"
        Display="Dynamic" ForeColor="Red" OnServerValidate="cuvCategory_ServerValidate"
        SetFocusOnError="true" Text=" * Category is invalid. Please enter Clothing, Footwear, or Accessories." /><br />
        <asp:Button runat="server" ID="btnSaveCategory" OnClick="btnSave_Click" Text="Save" />
        </div>

    </form>
</body>
</html>
