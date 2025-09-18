using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace _2908932024_Parcial2
{
	public partial class CategoriaProducto : System.Web.UI.Page
	{
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                CargarCategorias();
            }
        }

        private void CargarCategorias()
        {
            // Define tu cadena de conexión a la base de datos AdventureWorksLT2022.
            // Asegúrate de usar la autenticación adecuada.
            string connectionString = "Data Source=sqlventas2025.public.6b748ed8ba69.database.windows.net,3342;User ID=useradlt25;Password=utec202582;MultipleActiveResultSets=false;Encrypt=True;TrustServerCertificate=false;";
            string sqlQuery = "SELECT Name, rowguid FROM SalesLT.ProductCategory";

            try
            {
                // Abre la conexión y crea el comando dentro de un bloque 'using'.
                using (SqlConnection connection = new SqlConnection(connectionString))
                {
                    using (SqlCommand command = new SqlCommand(sqlQuery, connection))
                    {
                        connection.Open();

                        // Usa SqlDataReader para leer los datos.
                        using (SqlDataReader reader = command.ExecuteReader())
                        {
                            // Vincula los datos del lector al control Repeater.
                            Repeater1.DataSource = reader;
                            Repeater1.DataBind();
                        }
                    }
                }
            }
            catch (SqlException ex)
            {
                // Maneja cualquier error de conexión o consulta.
                Literal1.Text = "Ocurrió un error al cargar los datos: " + ex.Message;
            }
        }
    }
}