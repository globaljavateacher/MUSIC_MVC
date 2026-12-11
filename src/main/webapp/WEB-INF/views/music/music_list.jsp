<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="/WEB-INF/views/include/header.jsp" %>
<c:set var="musicList" value="${applicationScope.musicList }"></c:set>
<c:set var="total" value="${fn:length(musicList)}"></c:set>
		<style>
		  table, th, td {
		    border: 1px solid black;
		    border-collapse: collapse;
		  }
		</style>
	</head>
	<body>
		<div>
			<h1>MUSIC LIST</h1>
		</div>
		<hr>
		<div>
			전체 <c:out value="${total}"></c:out> 곡
			<table>
				<tr>
					<th>No.</th>
					<th>Key</th>
					<th>제목</th>
					<th>가수</th>
					<th>발매사</th>
					<th>발매일</th>
					<th>생성일시</th>
				</tr>
				<c:forEach var="music" items="${musicList }" varStatus="i" >
					<tr>
						<td><c:out value="${i.count}"></c:out></td>
						<td><c:out value="${music.key}"></c:out></td>
						<td><c:out value="${music.title}"></c:out></td>
						<td><c:out value="${music.vocal}"></c:out></td>
						<td><c:out value="${music.releaseComp}"></c:out></td>
						<td><c:out value="${music.releaseDate}"></c:out></td>
						<td><fmt:formatDate value="${music.createDate}" pattern="yyyy-MM-dd HH:mm:ss" /></td>
					</tr>
				</c:forEach>
			</table>
		</div>
<%@ include file="/WEB-INF/views/include/footer.jsp" %>
