<%@ page language="java" contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<html>
<head>
    <meta charset="UTF-8">
    <title>User List</title>
</head>
<body>

<h3>لیست کاربران</h3>
<a href="${pageContext.request.contextPath}/users/v1/new">➕ افزودن کاربر جدید</a>
<br/><br/>

<table border="1" cellpadding="5" cellspacing="0">
    <thead>
    <tr>
        <th>ID</th>
        <th>Name</th>
        <th>Last Name</th>
        <th>Birth Date</th>
        <th>Actions</th>
    </tr>
    </thead>
    <tbody>
    <c:forEach var="user" items="${users}">
        <tr>
            <td><c:out value="${user.id}"/></td>
            <td><c:out value="${user.name}"/></td>
            <td><c:out value="${user.lastName}"/></td>
            <td><c:out value="${user.birthDate}"/></td>
            <td>
                <a href="${pageContext.request.contextPath}/users/v1/edit/${user.id}">ویرایش</a> |
                <a href="${pageContext.request.contextPath}/users/v1/delete/${user.id}">حذف</a>
            </td>
        </tr>
    </c:forEach>
    </tbody>
</table>

</body>
</html>

