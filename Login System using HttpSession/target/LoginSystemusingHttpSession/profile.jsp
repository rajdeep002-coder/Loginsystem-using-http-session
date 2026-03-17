<%
String name = (String) session.getAttribute("username");
String email = (String) session.getAttribute("useremail");

if(name == null){
response.sendRedirect("login.jsp");
}
%>

<html>
<body>

<h2>Profile Page</h2>

Name: <%= name %><br>
Email: <%= email %><br><br>

<a href="home.jsp">Home</a>

</body>
</html>