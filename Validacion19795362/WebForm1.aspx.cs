using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Validacion19795362
{
    public partial class WebForm1 : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            // Este código se ejecuta cuando haces clic y la validación es exitosa
            if (Page.IsValid)
            {
            }

        }
        protected void cuvCategory_ServerValidate(object source, ServerValidateEventArgs args)
        {
            // Verifica si el valor coincide con los permitidos
            if (args.Value == "Clothing" || args.Value == "Footwear" || args.Value == "Accessories")
            {
                args.IsValid = true;
            }
            else
            {
                args.IsValid = false;
            }
        }
    }
}