<%@ page import="java.util.List" %><%--
  Created by IntelliJ IDEA.
  User: venom
  Date: 3/16/2026
  Time: 4:13 PM
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" isELIgnored="false" %>

<html>
<head>
    <title>Home Page</title>
</head>

<body>

<h1>This is a home page</h1>
<h1>Called by Home Controller</h1>

<%
String myName = (String) request.getAttribute("name");
Integer id = (Integer) request.getAttribute("id");
    List<String> things = (List<String>) request.getAttribute("things");
%>

<h1>Hello my name is <%=myName%></h1>

<h1>and my id is <%=id%></h1>
<h2>Things object: <%= things %></h2>
<%
    if(things != null){
        for(String item : things){
%>

<li><%= item %></li>

<%
        }
    }
%>

</body>
</html>
