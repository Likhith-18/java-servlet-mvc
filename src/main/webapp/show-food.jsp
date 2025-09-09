<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Likhith Food Cart</title>
</head>
<body>
	<c:forEach var="item" items="${foodItems}"> 
		${item.name}
	</c:forEach>
	
</body>
</html>