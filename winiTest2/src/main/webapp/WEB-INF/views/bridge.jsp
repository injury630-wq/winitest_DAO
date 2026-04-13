<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<%-- base href 로 상대경로가 컨텍스트 루트 기준으로 해석되게 함 --%>
<base href="${pageContext.request.contextPath}/"/>
</head>
<body>
<%-- 컨트롤러가 model 에 담은 param 맵을 그대로 hidden field 로 전송 --%>
<%-- JSP EL 에서 ${param} 은 request parameters 를 의미하므로 model attribute 접근 시 requestScope 명시 --%>
<form id="f" method="post" action="${requestScope.param.bridgeUrl}">
    <c:forEach var="e" items="${requestScope.param}">
        <c:if test="${e.key != 'bridgeUrl'}">
            <input type="hidden" name="${e.key}" value="${e.value}"/>
        </c:if>
    </c:forEach>
</form>
<script>document.getElementById('f').submit();</script>
</body>
</html>