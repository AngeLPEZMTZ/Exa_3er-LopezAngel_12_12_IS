<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@include file="conexion.jsp"%>
<%
    request.setCharacterEncoding("UTF-8");
    if (session.getAttribute("admin") == null) {
        if (conexion != null) conexion.close();
        response.sendRedirect("login.jsp");
        return;
    }

    String titulo = request.getParameter("titulo");
    String descripcion = request.getParameter("descripcion");
    String imagenUrl = request.getParameter("imagen_url");

    st = conexion.prepareStatement("INSERT INTO contenidos (titulo, descripcion, imagen_url) VALUES (?, ?, ?)");
    st.setString(1, titulo);
    st.setString(2, descripcion);
    st.setString(3, imagenUrl);
    st.executeUpdate();

    st.close();
    conexion.close();
    response.sendRedirect("admin.jsp?ok=1");
%>