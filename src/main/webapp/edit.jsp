<%@ include file="db.jsp" %>
<%
int id = Integer.parseInt(request.getParameter("id"));
PreparedStatement ps = con.prepareStatement("SELECT * FROM users WHERE id=?");
ps.setInt(1, id);
ResultSet rs = ps.executeQuery();
rs.next();
if(request.getParameter("update") != null) {
    String name = request.getParameter("name");
    String email = request.getParameter("email");
    String country = request.getParameter("country");
    ps = con.prepareStatement("UPDATE users SET name=?, email=?, country=? WHERE id=?");
    ps.setString(1, name);
    ps.setString(2, email);
    ps.setString(3, country);
    ps.setInt(4, id);
    ps.executeUpdate();
    response.sendRedirect("index.jsp");
}
%>
<form method="post">
    Name: <input type="text" name="name" value="<%= rs.getString("name") %>"><br>
    Email: <input type="email" name="email" value="<%= rs.getString("email") %>"><br>
    Country: <input type="text" name="country" value="<%= rs.getString("country") %>"><br>
    <input type="submit" name="update" value="Update">
</form>
