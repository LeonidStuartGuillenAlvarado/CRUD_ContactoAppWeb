<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="index.aspx.cs" Inherits="ContactosApp.index" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
    <title>Gestión de Contactos</title>

    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />

    <!-- Bootstrap JavaScript -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

</head>
<body>
    <form id="form1" runat="server">
        <div class="container mt-5">
            <!-- === Formulario  === -->
            <h2>Añadir Contacto</h2>

            <div class="col-12 col-sm-8 col-md-6 col-lg-4">
                <asp:Label ID="lblNombre" runat="server" Text="Nombre:" CssClass="form-label" />
                <asp:TextBox ID="txtNombre" runat="server" CssClass="form-control" />
                <asp:RequiredFieldValidator ID="rfvNombre" runat="server"
                    ControlToValidate="txtNombre"
                    ErrorMessage="El nombre es obligatorio *"
                    ForeColor="Red"
                    Display="Dynamic"
                    CssClass="text-danger" />
            </div>

            <div class="col-12 col-sm-8 col-md-6 col-lg-4">
                <asp:Label ID="lblTelefono" runat="server" Text="Teléfono:" CssClass="form-label" />
                <asp:TextBox ID="txtTelefono" runat="server" CssClass="form-control" />
                <asp:RequiredFieldValidator ID="rfvTelefono" runat="server"
                    ControlToValidate="txtTelefono"
                    ErrorMessage="El teléfono es obligatorio *"
                    ForeColor="Red"
                    Display="Dynamic"
                    CssClass="text-danger" />
                <asp:RegularExpressionValidator ID="revTelefono" runat="server"
                    ControlToValidate="txtTelefono"
                    ValidationExpression="^\d{7,15}$"
                    ErrorMessage="Ingrese un teléfono válido (solo números, 7 a 15 dígitos)"
                    ForeColor="Red"
                    Display="Dynamic"
                    CssClass="text-danger" />
            </div>

            <div class="col-12 col-sm-8 col-md-6 col-lg-4">
                <asp:Label ID="lblEmail" runat="server" Text="Email:" CssClass="form-label" />
                <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" />
                <asp:RequiredFieldValidator ID="rfvEmail" runat="server"
                    ControlToValidate="txtEmail"
                    ErrorMessage="El email es obligatorio *"
                    ForeColor="Red"
                    Display="Dynamic"
                    CssClass="text-danger" />
                <asp:RegularExpressionValidator ID="revEmail" runat="server"
                    ControlToValidate="txtEmail"
                    ValidationExpression="^[\w\.-]+@[\w\.-]+\.\w{2,4}$"
                    ErrorMessage="Ingrese un email válido"
                    ForeColor="Red"
                    Display="Dynamic"
                    CssClass="text-danger" />
            </div>

            <!-- Label para mensajes generales -->
            <div class="mb-3">
                <asp:Button ID="btnAgregar" runat="server" Text="Agregar" OnClick="btnAgregar_Click" CausesValidation="true" CssClass="btn btn-primary" />
                <asp:Label ID="lblMensaje" runat="server" Text="" ForeColor="Green" Font-Bold="true" CssClass="mt-2 d-block" />
            </div>

            <!-- === Listado de Contactos === -->
            <h2>Listado de Contactos</h2>
            <asp:GridView ID="gvContactos" runat="server" CssClass="table table-striped table-bordered"
                AutoGenerateColumns="false" DataKeyNames="Id"
                OnRowEditing="gvContactos_RowEditing"
                OnRowUpdating="gvContactos_RowUpdating"
                OnRowCancelingEdit="gvContactos_RowCancelingEdit"
                OnRowDeleting="gvContactos_RowDeleting"
                CellPadding="4" ForeColor="#333333" GridLines="None">

                <Columns>
                    <asp:BoundField DataField="Id" HeaderText="ID" ReadOnly="True" />

                    <asp:TemplateField HeaderText="Nombre">
                        <ItemTemplate>
                            <%# Eval("Nombre") %>
                        </ItemTemplate>
                        <EditItemTemplate>
                            <asp:TextBox ID="txtNombreEdit" runat="server" Text='<%# Bind("Nombre") %>' CssClass="form-control" />
                            <asp:RequiredFieldValidator ID="rfvNombreEdit" runat="server"
                                ControlToValidate="txtNombreEdit"
                                ErrorMessage="* Nombre obligatorio"
                                ForeColor="Red"
                                Display="Dynamic"
                                ValidationGroup="EditContactGroup"
                                CssClass="text-danger" />
                        </EditItemTemplate>
                    </asp:TemplateField>

                    <asp:TemplateField HeaderText="Teléfono">
                        <ItemTemplate>
                            <%# Eval("Telefono") %>
                        </ItemTemplate>
                        <EditItemTemplate>
                            <asp:TextBox ID="txtTelefonoEdit" runat="server" Text='<%# Bind("Telefono") %>' CssClass="form-control" />
                            <asp:RequiredFieldValidator ID="rfvTelefonoEdit" runat="server"
                                ControlToValidate="txtTelefonoEdit"
                                ErrorMessage="* Teléfono obligatorio"
                                ForeColor="Red"
                                Display="Dynamic"
                                ValidationGroup="EditContactGroup"
                                CssClass="text-danger" />
                            <asp:RegularExpressionValidator ID="revTelefonoEdit" runat="server"
                                ControlToValidate="txtTelefonoEdit"
                                ValidationExpression="^\d{7,15}$"
                                ErrorMessage="Teléfono inválido (7-15 dígitos)"
                                ForeColor="Red"
                                Display="Dynamic"
                                ValidationGroup="EditContactGroup"
                                CssClass="text-danger" />
                        </EditItemTemplate>
                    </asp:TemplateField>

                    <asp:TemplateField HeaderText="Email">
                        <ItemTemplate>
                            <%# Eval("Email") %>
                        </ItemTemplate>
                        <EditItemTemplate>
                            <asp:TextBox ID="txtEmailEdit" runat="server" Text='<%# Bind("Email") %>' CssClass="form-control" />
                            <asp:RequiredFieldValidator ID="rfvEmailEdit" runat="server"
                                ControlToValidate="txtEmailEdit"
                                ErrorMessage="* Email obligatorio"
                                ForeColor="Red"
                                Display="Dynamic"
                                ValidationGroup="EditContactGroup"
                                CssClass="text-danger" />
                            <asp:RegularExpressionValidator ID="revEmailEdit" runat="server"
                                ControlToValidate="txtEmailEdit"
                                ValidationExpression="^[\w\.-]+@[\w\.-]+\.\w{2,4}$"
                                ErrorMessage="Email inválido"
                                ForeColor="Red"
                                Display="Dynamic"
                                ValidationGroup="EditContactGroup"
                                CssClass="text-danger" />
                        </EditItemTemplate>
                    </asp:TemplateField>

                    <asp:TemplateField>
                        <ItemTemplate>
                            <asp:Button ID="btnEditar" runat="server" CommandName="Edit" Text="Editar" CssClass="btn btn-primary btn-sm" CausesValidation="false" />
                            <asp:Button ID="btnEliminar" runat="server" CommandName="Delete" Text="Eliminar" CssClass="btn btn-danger btn-sm ms-2" CausesValidation="false" OnClientClick="return confirm('¿Seguro que desea eliminar este contacto?');" />
                        </ItemTemplate>
                        <EditItemTemplate>
                            <asp:Button ID="btnActualizar" runat="server" CommandName="Update" Text="Actualizar" ValidationGroup="EditContactGroup" CssClass="btn btn-success btn-sm" />
                            <asp:Button ID="btnCancelar" runat="server" CommandName="Cancel" Text="Cancelar" CssClass="btn btn-secondary btn-sm ms-2" CausesValidation="false" />
                        </EditItemTemplate>
                    </asp:TemplateField>


                </Columns>

            </asp:GridView>

        </div>

        <!-- Loader de carga -->
        <div id="loader" class="d-none position-fixed top-50 start-50 translate-middle" style="z-index: 1050;">
            <div class="spinner-border text-primary" role="status" style="width: 3rem; height: 3rem;">
                <span class="visually-hidden">Loading...</span>
            </div>
        </div>

        <script>
            document.getElementById('<%= btnAgregar.ClientID %>').addEventListener('click', function (e) {
                if (typeof (Page_ClientValidate) === 'function') {
                    if (!Page_ClientValidate()) {
                        e.preventDefault();
                        return;
                    }
                }
                document.getElementById('loader').classList.remove('d-none');
            });

            document.getElementById('<%= gvContactos.ClientID %>').addEventListener('click', function (e) {
                if (e.target.tagName === 'BUTTON') {
                    if (e.target.innerText === 'Actualizar') {
                        if (typeof (Page_ClientValidate) === 'function') {
                            if (!Page_ClientValidate('EditContactGroup')) {
                                e.preventDefault();
                                return;
                            }
                        }
                    }
                    document.getElementById('loader').classList.remove('d-none');
                }
            });
        </script>
    </form>
</body>
</html>
