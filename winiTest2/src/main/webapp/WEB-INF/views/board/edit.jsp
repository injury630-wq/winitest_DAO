<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c"   uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>

<div class="container">
    <h2>게시판 수정</h2>
    <form action="board/editProc.do" method="post" enctype="multipart/form-data">
        <input type="hidden" name="boardNo"       value="${board.boardNo}"/>
        <input type="hidden" name="writerPw"      value="${board.writerPw}"/>
        <input type="hidden" name="searchType"    value="${param.searchType}"/>
        <input type="hidden" name="searchKeyword" value="${param.searchKeyword}"/>
        <input type="hidden" name="currentPageNo" value="${param.currentPageNo}"/>
        <table>
            <tr>
                <th>작성자</th>
                <td>
                    <input type="text" class="form-control" value="${board.writerName}" readonly/>
                </td>
                <th>등록일</th>
                <td>
                    <input type="text" class="form-control" value="${board.regDate}" readonly/>
                </td>
            </tr>
            <tr>
                <th><span class="required">*</span>제목</th>
                <td colspan="3">
                    <input type="text" name="title" class="form-control" value="${board.title}" maxlength="200"/>
                </td>
            </tr>
            <tr>
                <th><span class="required">*</span>내용</th>
                <td colspan="3">
                    <textarea name="content" class="form-control" rows="8" maxlength="3000">${board.content}</textarea>
                </td>
            </tr>
            <tr>
                <th>첨부파일</th>
                <td colspan="3">
                    <div class="file-item" id="file-item-temp" style="display:none;">
                        <span class="file-name"></span>
                        <button type="button" class="btn btn-danger btn-sm js-file-delete">X</button>
                    </div>
                    <div id="file-item-wrap">
                        <c:if test="${not empty fileList}">
                            <c:forEach var="file" items="${fileList}">
                                <div class="file-item">
                                    <span>${file.fileName}
                                        [<fmt:formatNumber value="${file.fileSize}" pattern="#,###"/>byte]
                                    </span>
                                    <button type="button" class="btn btn-danger btn-sm"
                                            onclick="deleteFile(${file.fileNo})">X</button>
                                </div>
                            </c:forEach>
                        </c:if>
                    </div>
                    <div class="mt-2">
                        <input type="file" multiple name="uploadFile" class="form-control"/>
                        <span class="text-muted" style="font-size:12px;">shift 혹은 ctrl을 눌러 여러 파일 등록가능합니다.</span>
                    </div>
                </td>
            </tr>
        </table>
        <div class="d-flex justify-content-center gap-2 mt-3">
            <button type="button" class="btn btn-outline-secondary"
                    onclick="goPost('board/detail.do', {boardNo:'${board.boardNo}', searchType:'${param.searchType}', searchKeyword:'${param.searchKeyword}', currentPageNo:'${param.currentPageNo}'})">취소</button>
            <button type="submit" class="btn btn-danger" onclick="return validate()">저장</button>
        </div>
    </form>
</div>

<script>
async function deleteFile(fileNo) {
    if (!confirm('파일을 삭제하시겠습니까?')) return;
    try {
        let response = await fetch('board/deleteFile.do?fileNo=' + fileNo);
        let result   = await response.json();
        if (result.msg === 'success') {
            alert('삭제됐습니다.');
            let wrap = document.querySelector('#file-item-wrap');
            wrap.innerHTML = '';
            result.fileList.forEach(function(file) {
                let row = document.querySelector('#file-item-temp').cloneNode(true);
                row.removeAttribute('id');
                row.style.display = '';
                row.querySelector('.file-name').textContent =
                    file.fileName + ' [' + file.fileSize.toLocaleString() + ' byte]';
                row.querySelector('.js-file-delete').addEventListener('click', function() {
                    deleteFile(file.fileNo);
                });
                wrap.appendChild(row);
            });
        } else {
            alert('삭제에 실패했습니다.');
        }
    } catch (e) {
        alert('오류가 발생했습니다.');
    }
}

function validate() {
    let title   = document.querySelector("input[name=title]").value.trim();
    let content = document.querySelector("textarea[name=content]").value.trim();
    if (!title)   { alert('제목을 입력하세요.'); return false; }
    if (!content) { alert('내용을 입력하세요.'); return false; }
    return true;
}
</script>
