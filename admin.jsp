<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@include file="conexion.jsp"%>
<%
    String adminSesion = (String) session.getAttribute("admin");
    if (adminSesion == null) {
        if (conexion != null) conexion.close();
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Gestión de Contenidos - Administrador</title>
    <link rel="stylesheet" href="css/bootstrap.min.css">
    <link rel="stylesheet" href="css/font-awesome.min.css">
</head>
<body style="background-color: #f4f6f9;">

<nav class="navbar navbar-inverse" style="border-radius: 0;">
    <div class="container">
        <div class="navbar-header">
            <a class="navbar-brand" href="index.jsp"><i class="fa fa-graduation-cap"></i> Panel Administrador - IA Generativa</a>
        </div>
        <ul class="nav navbar-nav navbar-right">
            <li><a href="index.jsp"><i class="fa fa-eye"></i> Ver Catálogo Público</a></li>
            <li><a href="cerrarSesion.jsp"><i class="fa fa-sign-out"></i> Cerrar Sesión</a></li>
        </ul>
    </div>
</nav>

<div class="container">
    <div class="row">
        <!-- Formulario de 3 campos (RF02) -->
        <div class="col-md-4">
            <div class="panel panel-primary">
                <div class="panel-heading">
                    <h4 class="panel-title"><i class="fa fa-plus-circle"></i> Registrar Nuevo Contenido (RF02)</h4>
                </div>
                <div class="panel-body">
                    <% if ("1".equals(request.getParameter("ok"))) { %>
                        <div class="alert alert-success">¡Contenido guardado en MySQL!</div>
                    <% } %>

                    <form action="guardarContenido.jsp" method="POST">
                        <!-- Campo 1 -->
                        <div class="form-group">
                            <label>1. Título del curso, tip o video:</label>
                            <input type="text" name="titulo" class="form-control" placeholder="Ej. Fórmulas de Excel con ChatGPT" maxlength="150" required>
                        </div>
                        <!-- Campo 2 -->
                        <div class="form-group">
                            <label>2. Descripción o consejo breve:</label>
                            <textarea name="descripcion" class="form-control" rows="4" placeholder="Escribe el tip, consejo o enlace del video breve..." required></textarea>
                        </div>
                        <!-- Campo 3 -->
                        <div class="form-group">
                            <label>3. URL de la imagen (o ruta img/):</label>
                            <input type="text" name="imagen_url" class="form-control" placeholder="https://... o img/curso1.jpg" required>
                        </div>
                        <button type="submit" class="btn btn-success btn-block"><i class="fa fa-save"></i> Guardar Contenido</button>
                    </form>
                </div>
            </div>
        </div>

        <!-- Consulta de lista de contenidos (RF02) -->
        <div class="col-md-8">
            <div class="panel panel-default">
                <div class="panel-heading">
                    <h4 class="panel-title"><i class="fa fa-list"></i> Lista de Contenidos Registrados</h4>
                </div>
                <div class="panel-body">
                    <div class="table-responsive">
                        <table class="table table-bordered table-striped">
                            <thead>
                                <tr>
                                    <th>ID</th>
                                    <th>Imagen</th>
                                    <th>Título</th>
                                    <th>Descripción</th>
                                </tr>
                            </thead>
                            <tbody>
                                <%
                                    st = conexion.prepareStatement("SELECT * FROM contenidos ORDER BY id_contenido DESC");
                                    rs = st.executeQuery();
                                    while (rs.next()) {
                                %>
                                <tr>
                                    <td><%= rs.getInt("id_contenido") %></td>
                                    <td><img src="<%= rs.getString("imagen_url") %>" width="70" height="45" style="object-fit: cover;"></td>
                                    <td><strong><%= rs.getString("titulo") %></strong></td>
                                    <td><%= rs.getString("descripcion") %></td>
                                </tr>
                                <%
                                    }
                                    rs.close();
                                    st.close();
                                    conexion.close();
                                %>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

</body>
</html>