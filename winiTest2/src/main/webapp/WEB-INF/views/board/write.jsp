<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<div class="container">
    <h2>게시판 등록</h2>
    <form action="board/writeProc.do" method="post" enctype="multipart/form-data">
        <input type="hidden" name="searchType"    value="${param.searchType}"/>
        <input type="hidden" name="searchKeyword" value="${param.searchKeyword}"/>
        <input type="hidden" name="currentPageNo" value="${param.currentPageNo}"/>
        <table>
            <tr>
                <th><span class="required">*</span>작성자</th>
                <td>
                    <input type="text" name="writerId" class="form-control" value="${sessionScope.loginUser.userName}" readonly/>
                </td>
                <th><span class="required">*</span>비밀번호</th>
                <td>
                    <input type="password" name="writerPw" class="form-control" placeholder="비밀번호 입력" maxlength="50"/>
                </td>
            </tr>
            <tr>
                <th><span class="required">*</span>제목</th>
                <td colspan="3">
                    <input type="text" name="title" class="form-control" placeholder="제목 입력" maxlength="200"/>
                </td>
            </tr>
            <tr>
                <th><span class="required">*</span>내용</th>
                <td colspan="3">
                    <textarea name="content" class="form-control" rows="8" placeholder="내용 입력" maxlength="3000"></textarea>
                </td>
            </tr>
            <tr>
                <th>첨부</th>
                <td colspan="3">
                    <input type="file" multiple name="uploadFile" class="form-control" id="fileInput"/>
                    <span class="text-muted" style="font-size:12px;">shift 혹은 ctrl을 눌러 여러 파일 등록가능합니다.</span>
					<div class="file-item file-item-temp" style="display:none;">
					    <span class="file-name">파일이름[byte]</span>
					</div>
					<div id="fileList">
					</div>
                </td>
            </tr>
        </table>
        <div class="d-flex justify-content-center gap-2 mt-3">
            <button type="button" class="btn btn-outline-secondary" onclick="goPost('board/list.do')">취소</button>
            <button type="submit" class="btn btn-danger" onclick="return validate()">저장</button>
        </div>
    </form>
</div>

<script>
/* 제목, 내용, 비밀번호 공백 체크 */
function validate() {
    let writerPw = document.querySelector("input[name=writerPw]").value.trim();
    let title    = document.querySelector("input[name=title]").value.trim();
    let content  = document.querySelector("textarea[name=content]").value.trim();
    if (!writerPw) { alert("비밀번호를 입력하세요."); return false; }
    if (!title)    { alert("제목을 입력하세요."); return false; }
    if (!content)  { alert("내용을 입력하세요."); return false; }
    return true;
}

const fileInput = document.getElementById('fileInput');
const fileInfo = document.getElementById('fileInfo');

/* 파일  첨부 선택시 크기제한, 개수제한, 선택한 파일 view  */
fileInput.addEventListener('change', function () {
    const maxSize = 10 * 1024 * 1024; //10mb

    let valid = true;

    for (const file of files) {
        if (file.size > maxSize) {
            alert(file.name + " 은(는) 10MB 초과");
            valid = false;
            break;
        }
    }

    if (!valid) {
        this.value = "";
    }
    
    // view 초기화
    fileList.innerHTML = "";
    // 파일갯수 제한
    if (this.files.length > 5) {
        alert("파일은 최대 5개까지만 선택 가능합니다.");
        this.value = ""; // 선택 초기화
    }
    if (!files || files.length === 0) {
        return;
    }
    
    // 선택한 파일 목록 view에 보여주기
    let files = this.files;
    let template = document.querySelector(".file-item-temp");
    let fileList = document.querySelector("#fileList");
    
    for (let i = 0; i < files.length; i++) {
        let file = files[i];

        let clone = template.cloneNode(true); // true = 자식까지 복사

        clone.style.display = "block";

        const name = file.name;
        const size = file.size.toLocaleString();

        const span = clone.querySelector(".file-name");
        span.textContent = "파일명: " + name + " / [" + size + " bytes]";

        fileList.appendChild(clone);
    }
});
</script>
