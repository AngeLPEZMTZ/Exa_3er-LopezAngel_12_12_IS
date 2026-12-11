<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@include file="conexion.jsp"%>
<%
    request.setCharacterEncoding("UTF-8");
    String correo = request.getParameter("correo");
    String password = request.getParameter("password");

    st = conexion.prepareStatement("SELECT * FROM administradores WHERE correo = ? AND password = ?");
    st.setString(1, correo);
    st.setString(2, password);
    rs = st.executeQuery();

    if (rs.next()) {
        session.setAttribute("admin", rs.getString("nombre"));
        session.setAttribute("rol", rs.getString("rol"));
        rs.close();
        st.close();
        conexion.close();
        response.sendRedirect("admin.jsp");
    } else {
        rs.close();
        st.close();
        conexion.close();
        response.sendRedirect("login.jsp?error=1");
    }
%>