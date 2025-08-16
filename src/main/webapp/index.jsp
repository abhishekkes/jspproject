<%@ include file="db.jsp" %>
<html>
<head><title>User List</title></head>
<body>
<h2>Users</h2>
<a href="add.jsp">Add New User</a>
<table border="1">
<tr><th>ID</th><th>Name</th><th>Email</th><th>Country</th><th>Actions</th></tr>
<%
    Statement stmt = con.createStatement();
    ResultSet rs = stmt.executeQuery("SELECT * FROM users");
    while(rs.next()) {
%>
<tr>
    <td><%= rs.getInt("id") %></td>
    <td><%= rs.getString("name") %></td>
    <td><%= rs.getString("email") %></td>
    <td><%= rs.getString("country") %></td>
    <td>
        <a href="edit.jsp?id=<%= rs.getInt("id") %>">Edit</a> |
        <a href="delete.jsp?id=<%= rs.getInt("id") %>">Delete</a>
    </td>
</tr>
<% } %>
</table>
</body>
</html>
