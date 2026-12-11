<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@include file="conexion.jsp"%>
<%
    String adminSesion = (String) session.getAttribute("admin");
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Plataforma Universitaria - IA Generativa y Excel</title>
    <link rel="stylesheet" href="css/bootstrap.min.css">
    <link rel="stylesheet" href="css/font-awesome.min.css">
    <style>
        body { background-color: #f4f6f9; }
        .navbar-custom { background-color: #1f2937; border-radius: 0; border: none; }
        .navbar-custom .navbar-brand, .navbar-custom .navbar-nav > li > a { color: #ffffff; }
        .card-curso { background: #fff; border-radius: 6px; border: 1px solid #ddd; margin-bottom: 25px; overflow: hidden; box-shadow: 0 2px 4px rgba(0,0,0,0.05); }
        .card-curso img { width: 100%; height: 190px; object-fit: cover; }
        .card-body { padding: 15px; }
    </style>
</head>
<body>

<nav class="navbar navbar-inverse navbar-custom">
    <div class="container">
        <div class="navbar-header">
            <a class="navbar-brand" href="index.jsp"><i class="fa fa-graduation-cap"></i> IA Generativa & Excel</a>
        </div>
        <ul class="nav navbar-nav navbar-right">
            <% if (adminSesion != null) { %>
                <li><a href="admin.jsp"><i class="fa fa-cog"></i> Panel Administrador (<%= adminSesion %>)</a></li>
                <li><a href="cerrarSesion.jsp"><i class="fa fa-sign-out"></i> Cerrar Sesión</a></li>
            <% } else { %>
                <li><a href="login.jsp"><i class="fa fa-lock"></i> Acceso Administrador</a></li>
            <% } %>
        </ul>
    </div>
</nav>

<div class="container" style="margin-top: 20px;">
    <div class="jumbotron" style="background-color: #ffffff; border: 1px solid #ddd; padding: 25px;">
        <h2><i class="fa fa-lightbulb-o text-primary"></i> Catálogo de Tips, Consejos y Cursos</h2>
        <p>Recursos breves y prácticos sobre Inteligencia Artificial Generativa aplicados al aprendizaje de Excel y herramientas universitarias.</p>
    </div>

    <div class="row">
        <%
            if (conexion != null) {
                st = conexion.prepareStatement("SELECT * FROM contenidos ORDER BY id_contenido DESC");
                rs = st.executeQuery();
                while (rs.next()) {
        %>
        <div class="col-md-4">
            <div class="card-curso">
                <img src="<%= rs.getString("imagen_url") %>" alt="Imagen del curso">
                <div class="card-body">
                    <span class="label label-primary">IA Generativa / Tip</span>
                    <h4><strong><%= rs.getString("titulo") %></strong></h4>
                    <p><%= rs.getString("descripcion") %></p>
                    <small class="text-muted"><i class="fa fa-calendar"></i> Publicado: <%= rs.getTimestamp("fecha_registro") %></small>
                </div>
            </div>
        </div>
        <%
                }
                rs.close();
                st.close();
                conexion.close();
            }
        %>
    </div>
</div>

<script src="js/jquery.min.js"></script>
<script src="js/bootstrap.min.js"></script>
</body>
</html>