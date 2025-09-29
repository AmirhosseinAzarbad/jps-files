<%@ page language="java" contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html>
<head>
    <meta charset="UTF-8">
    <title>User Management</title>
</head>
<body>

<h2>
    <c:choose>
        <c:when test="${user.id != null}">
            Edit User
        </c:when>
        <c:otherwise>
            Add New User
        </c:otherwise>
    </c:choose>
</h2>

<form action="${pageContext.request.contextPath}/users/v1" method="post">
    <c:if test="${user.id != null}">
        <input type="hidden" name="id" value="${user.id}"/>
    </c:if>

    <label>User ID:</label>
    <input type="text" name="id" value="${user.id}" required pattern="^\d{10}$"
           title="User ID must be exactly 10 digits"/><br/><br/>

    <label>Name:</label>
    <input type="text" name="name" value="${user.name}" required pattern="^[\u0600-\u06FF]+( [\u0600-\u06FF]+)*$"
           title="Only Persian chars"/><br/><br/>

    <label>Last Name:</label>
    <input type="text" name="lastName" value="${user.lastName}" required
           pattern="^[\u0600-\u06FF]+( [\u0600-\u06FF]+)*$" title="Only Persian chars"/><br/><br/>

    <label>Birth Date:</label>
    <input type="text" name="birthDate" value="${user.birthDate}" required pattern="^\d{4}/\d{2}/\d{2}$"
           title="YYYY/MM/DD"/><br/><br/>

    <input type="submit" value="Save"/>
</form>

</body>
</html>


