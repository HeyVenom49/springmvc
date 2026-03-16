<%--
  Created by IntelliJ IDEA.
  User: venom
  Date: 3/16/2026
  Time: 4:18 PM
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" isELIgnored="false" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<html>
<head>
    <title>Help Page</title>
</head>
<body>

<h2>${help}</h2>

<c:forEach var="item" items="${things}">
    <h1>${item}</h1>
</c:forEach>
</body>
</html>
