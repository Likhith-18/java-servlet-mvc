<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<style>
    table { width: 100%; border-collapse: collapse; background: #fff; }
    thead th { background: #111827; color: #fff; text-align: left; padding: 12px 14px; }
    tbody td { padding: 12px 14px; border-top: 1px solid #e5e7eb; vertical-align: middle; }
    tbody tr:nth-child(even) { background: #fafafa; }
    tbody tr:hover { background: #f0f4ff; }
    td:last-child { text-align: right; font-variant-numeric: tabular-nums; }
 </style>
<title>Likhith Food Cart</title>

</head>
<body>
	<h1>Menu of Food Items</h1>
	
	<table>
		<thead>
			<tr>
				<th>S.No</th>
				<th>Name</th>
				<th>Price</th>
			</tr>
		</thead>
		<tbody>
			<c:forEach var="item" items="${foodItems}">
				<tr>
					<td>${item.id}</td>
					<td>${item.name}</td>
					<td>${item.price}</td>
				</tr>
			</c:forEach>
		</tbody>
	</table>
	
</body>
</html>