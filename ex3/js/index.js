// 1. 요소 가져오기
const inputVal = document.getElementById("email-input");
const btn = document.getElementById("submit-btn");

// 2. 이벤트 리스너 등록 (점 . 을 사용)
btn.addEventListener("click", function() {
    const email = inputVal.value;
    
    // 3. 이메일 정규표현식 검사 (JS 방식)
    const emailPattern = /^\S+@\S+\.\S+$/;
    
    if (email && emailPattern.test(email)) {
        // 4. 알림창 (문자열 합치기는 + 사용)
        window.alert("이메일: " + email);
    } else {
        window.alert("이메일 형식에 맞추어 주세요.");
    }
});