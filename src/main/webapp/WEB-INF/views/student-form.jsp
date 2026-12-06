<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>Student Form</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<div class="container narrow">
  <h1><c:out value="${student.id == 0 ? 'Add Student' : 'Edit Student'}"/></h1>

  <c:if test="${not empty error}">
    <div class="alert error"><c:out value="${error}"/></div>
  </c:if>

  <form method="post" action="students">
    <input type="hidden" name="id" value="${student.id}">

    <label>Name</label>
    <input type="text" name="name" required value="<c:out value='${student.name}'/>">

    <label>Roll Number</label>
    <input type="text" name="rollNo" required value="<c:out value='${student.rollNo}'/>">

    <label>Email</label>
    <input type="email" name="email" required value="<c:out value='${student.email}'/>">

    <label>Phone (10 digits)</label>
    <input type="text" name="phone" pattern="\d{10}" value="<c:out value='${student.phone}'/>">

    <label>Department</label>
    <input type="text" name="department" required value="<c:out value='${student.department}'/>">

    <label>Year</label>
    <select name="year" required>
      <c:forEach var="y" begin="1" end="4">
        <option value="${y}" ${student.year == y ? 'selected' : ''}>${y}</option>
      </c:forEach>
    </select>

    <div class="actions">
      <button type="submit">Save</button>
      <a href="students">Cancel</a>
    </div>
  </form>
</div>
</body>
</html>
