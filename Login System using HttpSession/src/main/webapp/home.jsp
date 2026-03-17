<%
String name = request.getParameter("name");
String email = request.getParameter("email");

if(name != null && email != null){
    session.setAttribute("username", name);
    session.setAttribute("useremail", email);
}

name = (String) session.getAttribute("username");
email = (String) session.getAttribute("useremail");

if(name == null){
    response.sendRedirect("login.jsp");
    return;
}
%>

<html>
<head>
<title>Home</title>
</head>

<body>

<h2>Welcome <%= name %></h2>
<p>Email: <%= email %></p>

<br>

<a href="profile.jsp">Profile</a><br><br>
<a href="about.jsp">About</a><br><br>
<a href="logout.jsp">Logout</a>

</body>
</html>