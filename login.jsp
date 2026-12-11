<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login Administrador</title>
    <link rel="stylesheet" href="css/bootstrap.min.css">
    <link rel="stylesheet" href="css/font-awesome.min.css">
</head>
<body style="background-color: #f4f6f9;">

<div class="container" style="margin-top: 70px;">
    <div class="row">
        <div class="col-md-4 col-md-offset-4">
            <div class="panel panel-default">
                <div class="panel-heading text-center">
                    <h4><i class="fa fa-user-secret"></i> Acceso Administrador</h4>
                </div>
                <div class="panel-body">
                    <% if ("1".equals(request.getParameter("error"))) { %>
                        <div class="alert alert-danger">Correo o contraseña incorrectos.</div>
                    <% } %>

                    <form action="validarLogin.jsp" method="POST">
                        <div class="form-group">
                            <label>Correo institucional:</label>
                            <input type="email" name="correo" class="form-control" placeholder="admin@universidad.edu.mx" required>
                        </div>
                        <div class="form-group">
                            <label>Contraseña:</label>
                            <input type="password" name="password" class="form-control" placeholder="••••••••" required>
                        </div>
                        <button type="submit" class="btn btn-primary btn-block">Ingresar</button>
                    </form>
                </div>
                <div class="panel-footer text-center">
                    <a href="index.jsp"><i class="fa fa-arrow-left"></i> Volver al catálogo</a>
                </div>
            </div>
        </div>
    </div>
</div>

</body>
</html>