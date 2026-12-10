# 야, 게이야!! — 인터랙티브 기사

‘게이’라는 단어가 호칭·조롱으로 무분별하게 쓰이는 현상을 다루는 인터랙티브 기사입니다.
서버 없이 `index.html` 하나로 동작합니다.

## GitHub Pages 배포

1. GitHub에서 새 저장소를 만듭니다 (Public).
2. 이 폴더의 파일(`index.html`, `README.md`, `.nojekyll`)을 저장소 맨 위에 올립니다.
   - 웹에서: **Add file → Upload files** 로 끌어다 놓고 **Commit changes**
   - 터미널에서:
     ```bash
     git init
     git add .
     git commit -m "first commit"
     git branch -M main
     git remote add origin https://github.com/<아이디>/<저장소이름>.git
     git push -u origin main
     ```
3. 저장소의 **Settings → Pages** 에서
   **Source: Deploy from a branch**, **Branch: `main` / `/ (root)`** 를 고르고 **Save**.
4. 1~2분 뒤 `https://<아이디>.github.io/<저장소이름>/` 에서 열립니다.

## 수정하는 곳 (모두 `index.html` 안)

| 무엇 | 위치 |
|---|---|
| 팝업 문구 (실제 500개 용례로 교체) | `<script type="application/json" id="popupPhrases">` 의 `items` 배열 |
| 블루스크린 아래 안내 문구 | 같은 JSON의 `"temporary"` — `false`(현재)면 최종 문구, `true`면 임시 데이터 안내 |
| 글자 크기·행간·본문 너비, 인트로 속도, 인트로 스크롤 가속(`boostPerScroll`), 유형별 비율(`types`), 겹침 확률·장수(`stack`, `cascade`), 단계별 진행률·간격·최대 개수·크기·유형 확률·위치, 화면 점령·검은 화면·블루스크린 시간 | 스크립트 맨 위 `CONFIG` 객체 |
| 후반부 첫 문장 대안 | `secondHalf` 위 HTML 주석 |

- 문구 항목은 문자열 또는 다음 형식으로 넣습니다. `meta`는 팝업 제목 아래 작게 표시되고, `source`는 기록용으로 화면에 나오지 않습니다.
  ```json
  { "text": "엽떡 더 착한맛 먹으면 게이? 절대 매워서 그런거아님",
    "meta": "ㅇㅇ  2026.11.08 13:24:23  조회 82  추천 0  댓글 14",
    "source": "https://..." }
  ```
- 실제 성적 지향을 중립적으로 지칭하는 용례(1번 유형)는 팝업 문구에 넣지 않습니다.
- `Esc` 키를 누르면 팝업 연출이 끝나고 기사를 계속 읽을 수 있습니다.
- 서체(Noto Serif KR 등)는 Google Fonts에서 불러오며, 불러오지 못하면 바탕체 계열로 표시됩니다.
