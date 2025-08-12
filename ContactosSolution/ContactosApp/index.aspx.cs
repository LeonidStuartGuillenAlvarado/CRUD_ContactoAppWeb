using System;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Configuration;
using System.Data.SqlClient;
using System.Data;

namespace ContactosApp
{
    public partial class index : System.Web.UI.Page
    {
        string cadena = ConfigurationManager.ConnectionStrings["conexion"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                CargarContactos();
                LimpiarMensaje();
            }
        }

        void CargarContactos()
        {
            using (SqlConnection con = new SqlConnection(cadena))
            {
                SqlDataAdapter da = new SqlDataAdapter("SELECT * FROM Contactos", con);
                DataTable dt = new DataTable();
                da.Fill(dt);
                gvContactos.DataSource = dt;
                gvContactos.DataBind();
            }
        }

        void MostrarMensaje(string mensaje, string tipoBootstrap)
        {
            lblMensaje.Text = mensaje;
            lblMensaje.CssClass = $"alert alert-{tipoBootstrap} mt-3"; // Alerts en Bootstrap
            lblMensaje.Visible = true;
        }

        void LimpiarMensaje()
        {
            lblMensaje.Text = "";
            lblMensaje.CssClass = "";
            lblMensaje.Visible = false;
        }

        protected void btnAgregar_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid)
            {
                MostrarMensaje("Por favor, corrija los errores antes de agregar el contacto.", "danger");
                return;
            }

            try
            {
                using (SqlConnection con = new SqlConnection(cadena))
                {
                    SqlCommand cmd = new SqlCommand("INSERT INTO Contactos (Nombre, Telefono, Email) VALUES (@Nombre, @Telefono, @Email)", con);
                    cmd.Parameters.AddWithValue("@Nombre", txtNombre.Text.Trim());
                    cmd.Parameters.AddWithValue("@Telefono", txtTelefono.Text.Trim());
                    cmd.Parameters.AddWithValue("@Email", txtEmail.Text.Trim());

                    con.Open();
                    cmd.ExecuteNonQuery();
                }

                MostrarMensaje("Contacto agregado correctamente.", "success");

                CargarContactos();

                txtNombre.Text = "";
                txtTelefono.Text = "";
                txtEmail.Text = "";
            }
            catch (Exception ex)
            {
                MostrarMensaje("Error al agregar el contacto: " + ex.Message, "danger");
            }
        }

        protected void gvContactos_RowEditing(object sender, GridViewEditEventArgs e)
        {
            gvContactos.EditIndex = e.NewEditIndex;
            CargarContactos();
            LimpiarMensaje();
        }

        protected void gvContactos_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
        {
            gvContactos.EditIndex = -1;
            CargarContactos();
            LimpiarMensaje();
        }

        protected void gvContactos_RowUpdating(object sender, GridViewUpdateEventArgs e)
        {
            GridViewRow row = gvContactos.Rows[e.RowIndex];
            Page.Validate("EditContactGroup");
            if (!Page.IsValid)
            {
                MostrarMensaje("Por favor, corrija los errores antes de actualizar.", "danger");
                return;
            }
            try
            {
                int id = Convert.ToInt32(gvContactos.DataKeys[e.RowIndex].Value);
                string nombre = ((TextBox)row.FindControl("txtNombreEdit")).Text.Trim();
                string telefono = ((TextBox)row.FindControl("txtTelefonoEdit")).Text.Trim();
                string email = ((TextBox)row.FindControl("txtEmailEdit")).Text.Trim();

                using (SqlConnection con = new SqlConnection(cadena))
                {
                    SqlCommand cmd = new SqlCommand("UPDATE Contactos SET Nombre=@Nombre, Telefono=@Telefono, Email=@Email WHERE Id=@Id", con);
                    cmd.Parameters.AddWithValue("@Id", id);
                    cmd.Parameters.AddWithValue("@Nombre", nombre);
                    cmd.Parameters.AddWithValue("@Telefono", telefono);
                    cmd.Parameters.AddWithValue("@Email", email);

                    con.Open();
                    cmd.ExecuteNonQuery();
                }

                gvContactos.EditIndex = -1;
                CargarContactos();

                MostrarMensaje("Contacto actualizado correctamente.", "success");
            }
            catch (Exception ex)
            {
                MostrarMensaje("Error al actualizar el contacto: " + ex.Message, "danger");
            }
        }

        protected void gvContactos_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            try
            {
                int id = Convert.ToInt32(gvContactos.DataKeys[e.RowIndex].Value);

                using (SqlConnection con = new SqlConnection(cadena))
                {
                    SqlCommand cmd = new SqlCommand("DELETE FROM Contactos WHERE Id=@Id", con);
                    cmd.Parameters.AddWithValue("@Id", id);

                    con.Open();
                    cmd.ExecuteNonQuery();
                }

                CargarContactos();

                MostrarMensaje("Contacto eliminado correctamente.", "success");
            }
            catch (Exception ex)
            {
                MostrarMensaje("Error al eliminar el contacto: " + ex.Message, "danger");
            }
        }
    }
}
