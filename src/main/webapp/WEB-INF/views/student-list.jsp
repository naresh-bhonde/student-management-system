<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>Students</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<div class="container">
  <h1>Student Management System</h1>

  <c:if test="${not empty param.msg}">
    <div class="alert success"><c:out value="${param.msg}"/></div>
  </c:if>

  <div class="toolbar">
    <form method="get" action="students">
      <input type="text" name="q" placeholder="Search by name or roll no" value="<c:out value='${q}'/>">
      <button type="submit">Search</button>
    </form>
    <a class="btn" href="students?action=new">+ Add Student</a>
  </div>

  <table>
    <thead>
      <tr><th>ID</th><th>Name</th><th>Roll No</th><th>Email</th><th>Phone</th><th>Department</th><th>Year</th><th>Actions</th></tr>
    </thead>
    <tbody>
      <c:forEach var="s" items="${students}">
        <tr>
          <td>${s.id}</td>
          <td><c:out value="${s.name}"/></td>
          <td><c:out value="${s.rollNo}"/></td>
          <td><c:out value="${s.email}"/></td>
          <td><c:out value="${s.phone}"/></td>
          <td><c:out value="${s.department}"/></td>
          <td>${s.year}</td>
          <td>
            <a href="students?action=edit&id=${s.id}">Edit</a> |
            <a class="danger" href="students?action=delete&id=${s.id}"
               onclick="return confirm('Delete this student?')">Delete</a>
          </td>
        </tr>
      </c:forEach>
      <c:if test="${empty students}">
        <tr><td colspan="8" class="empty">No students found.</td></tr>
      </c:if>
    </tbody>
  </table>
</div>
</body>
</html>
