<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<%@ taglib prefix="c"   uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<%@ taglib prefix="ui"  uri="http://egovframework.gov/ctl/ui"%>

<div class="container">
    <h2>게시판 목록</h2>

    <form id="searchForm" action="board/list.do" method="post">
        <input type="hidden" name="currentPageNo" id="currentPageNo" value="1"/>
        <div class="border p-3 mb-3">
            <div class="d-flex gap-2 mb-2">
                <select name="searchType" class="form-select" style="width:auto; min-width:90px;">
                    <option value="">전체</option>
                    <option value="title"     <c:if test="${param.searchType == 'title'}"    >selected</c:if>>제목</option>
                    <option value="writer_name" <c:if test="${param.searchType == 'writerName'}">selected</c:if>>작성자</option>
                </select>
                <input type="text" name="searchKeyword" class="form-control" value="${param.searchKeyword}" placeholder="검색어를 입력하세요."/>
            </div>
            <div class="text-center">
                <button type="submit" class="btn btn-danger px-4">검색</button>
            </div>
        </div>
    </form>

    <p class="mb-2" style="font-size:14px;">전체 : <strong style="color:#c0392b;"><fmt:formatNumber value="${paginationInfo.totalRecordCount}" pattern="#,###"/></strong>건</p>

    <table class="board-list">
        <thead>
            <tr>
                <th style="width:10%">순번</th>
                <th style="width:38%">제목</th>
                <th style="width:20%">작성자</th>
                <th style="width:17%">등록일</th>
                <th style="width:15%">조회수</th>
            </tr>
        </thead>
        <tbody>
            <c:choose>
                <c:when test="${empty list}">
                    <tr><td colspan="5">게시글이 없습니다.</td></tr>
                </c:when>
                <c:otherwise>
                    <c:forEach var="board" items="${list}" varStatus="status">
                        <tr onclick="goDetail('${board.boardNo}')" style="cursor:pointer;">
                            <td>${paginationInfo.totalRecordCount
                                - (paginationInfo.currentPageNo - 1) * paginationInfo.recordCountPerPage
                                - status.index}</td>
                            <td class="title re-lev${board.reLev}">
                                <c:if test="${board.reLev > 0}">ㄴ </c:if>${board.title}
                            </td>
                            <td>${board.writerName}</td>
                            <td>${board.regDate}</td>
                            <td>${board.hit}</td>
                        </tr>
                    </c:forEach>
                </c:otherwise>
            </c:choose>
        </tbody>
    </table>
    <div class="paging">
		<nav aria-label="Page navigation example">
		  <ul class="pagination">
        	<ui:pagination paginationInfo="${paginationInfo}" type="text" jsFunction="linkPage"/>
		  </ul>
		</nav>
    </div>

    <div class="text-end mt-2">
        <button type="button" class="btn btn-danger" onclick="goPost('board/write.do')">글쓰기</button>
    </div>
</div>

<form id="boardMoveForm" method="post">
    <input type="hidden" name="boardNo"       id="fBoardNo"/>
    <input type="hidden" name="searchType"    value="${param.searchType}"/>
    <input type="hidden" name="searchKeyword" value="${param.searchKeyword}"/>
    <input type="hidden" name="currentPageNo" id="fCurrentPageNo" value="${paginationInfo.currentPageNo}"/>
</form>

<script>
	/* 검색조건 유지 + 무조건 1페이지부터 로딩 */
    function linkPage(pageNo) {
        document.querySelector('#currentPageNo').value = pageNo;
        document.querySelector('#searchForm').submit();
    }
	/* 현 검색조건 가지고 상세조회폼 이동 */
    function goDetail(boardNo) {
        let form = document.querySelector('#boardMoveForm');
        form.action = 'board/detail.do';
        document.querySelector('#fBoardNo').value = boardNo;
        form.submit();
    }
    // 뒤로가기 이벤트시 조회수 재로딩
    window.onpageshow = function(event){   // onpageshow는 page 호출되면 캐시든 아니든 무조건 호출된다.
        if (event.persisted || (window.performance && window.performance.navigation.type == 2)){
            // 사파리 or 안드로이드에서 뒤로가기로 넘어온 경우 캐시를 이용해 화면을 보여주는데, 
            // 이때 사파리의 경우 event.persisted 가 ture다. 
            // 그외 브라우저(크롬 등)에서는 || 뒤에 있는 조건으로 뒤로가기인지 체크가 가능하다!
            window.location.reload();
        }
    };
</script>
