<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<div class="container">
    <h2>답변글 등록</h2>

    <div class="bg-light p-3 text-truncate" style="max-width: 100%;"> <span>(원글제목) </span> ${board.title}</div>

    <form action="board/replyProc.do" method="post" enctype="multipart/form-data">
        <input type="hidden" name="parentNo" value="${board.boardNo}"/>
        <input type="hidden" name="ref"      value="${board.ref}"/>
        <input type="hidden" name="reLev"    value="${board.reLev}"/>
        <input type="hidden" name="reSeq"    value="${board.reSeq}"/>
        <table>
            <tr>
                <th><span class="required">*</span>작성자</th>
                <td>
                    <input type="text" name="writerId" class="form-control" value="${sessionScope.loginUser.userName}" readonly required/>
                </td>
                <th><span class="required">*</span>비밀번호</th>
                <td>
                    <input type="password" name="writerPw" class="form-control" placeholder="비밀번호 입력" maxlength="50" required/>
                </td>
            </tr>
            <tr>
                <th><span class="required">*</span>제목</th>
                <td colspan="3">
                    <input type="text" name="title" class="form-control" value="Re: ${board.title}" maxlength="200" required/>
                </td>
            </tr>
            <tr>
                <th><span class="required">*</span>내용</th>
                <td colspan="3">
                    <textarea name="content" class="form-control" rows="8" placeholder="내용 입력" maxlength="3000" required></textarea>
                </td>
            </tr>
            <tr>
                <th>첨부파일</th>
                <td colspan="3">
                    <input type="file" multiple name="uploadFile" class="form-control"/>
                    <span class="text-muted" style="font-size:12px;">shift 혹은 ctrl을 눌러 여러 파일 등록가능합니다.</span>
                </td>
            </tr>
        </table>
        <div class="d-flex justify-content-center gap-2 mt-3">
            <button type="button" class="btn btn-outline-secondary"
                    onclick="goPost('board/detail.do', {boardNo:'${board.boardNo}'})">취소</button>
            <button type="submit" class="btn btn-danger" onclick="return validate()">저장</button>
        </div>
    </form>
</div>

<script>
function validate() {
    let writerPw = document.querySelector("input[name=writerPw]").value.trim();
    let title    = document.querySelector("input[name=title]").value.trim();
    let content  = document.querySelector("textarea[name=content]").value.trim();
    if (!writerPw) { alert('비밀번호를 입력하세요.'); return false; }
    if (!title)    { alert('제목을 입력하세요.'); return false; }
    if (!content)  { alert('내용을 입력하세요.'); return false; }
    return true;
}
</script>
