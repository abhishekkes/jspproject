<%@ include file="db.jsp" %>
<%
if(request.getParameter("submit") != null) {
    String name = request.getParameter("name");
    String email = request.getParameter("email");
    String country = request.getParameter("country");

    PreparedStatement ps = con.prepareStatement("INSERT INTO users (name, email, country) VALUES (?, ?, ?)");
    ps.setString(1, name);
    ps.setString(2, email);
    ps.setString(3, country);
    ps.executeUpdate();
    response.sendRedirect("index.jsp");
}
%>
<form method="post">
    Name: <input type="text" name="name" required><br>
    Email: <input type="email" name="email" required><br>
    Country: <input type="text" name="country" required><br>
    <input type="submit" name="submit" value="Add User">
</form>
