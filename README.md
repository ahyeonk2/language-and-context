# 게이라는 단어, 어디까지 쓰일까? — 인터랙티브 기사 (찌라시 인트로 버전)

첫 화면에서 실제 게시글 제목 22개가 하나씩 나타나며 화면을 도배하는 활자 콜라주 버전입니다(‘게이’는 빨강). 기사 중간의 팝업 연출과 블루스크린 전환은 첫 버전과 같습니다.
첫 화면 문구와 장수·속도는 `index.html` 스크립트의 `INTRO` 객체에서 바꿉니다.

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

- 문구 항목 형식: `use`는 `"조롱"` 또는 `"호칭"`. 2번 항목을 누르면 조롱, 3번을 누르면 호칭 문구 위주로 뜹니다. `meta`는 선택이며 팝업 제목 아래 작게 표시됩니다.
  ```json
  { "text": "마라탕은 게이 맞음", "use": "조롱" }
  { "text": "게이야 뭐하냐", "use": "호칭" }
  ```
- 실제 성적 지향을 중립적으로 지칭하는 용례(1번 유형)는 팝업 문구에 넣지 않습니다.
- `Esc` 키를 누르면 팝업 연출이 끝나고 기사를 계속 읽을 수 있습니다.
- 서체(Noto Serif KR 등)는 Google Fonts에서 불러오며, 불러오지 못하면 바탕체 계열로 표시됩니다.

## 댓글 (Supabase)
댓글은 Supabase의 `public.language_article_comments` 표에 저장됩니다. 모든 방문자가 로그인 없이 같은 댓글 기록을 읽고 쓸 수 있습니다. URL의 경로, 쿼리, 해시가 달라도 같은 기사 식별자 `gay-article-v2`를 사용합니다.

- 연결 정보: `index.html`의 `const SUPA`. 브라우저 공개용 publishable 키만 사용합니다.
- 공용 댓글은 서버에 저장되며, 페이지를 다시 열거나 다른 기기에서 접속해도 조회됩니다. 열린 페이지는 15초마다, 또는 다시 탭으로 돌아올 때 새 댓글을 불러옵니다.
- 500개보다 오래된 댓글도 순차적으로 조회합니다.
- 방문자는 댓글을 등록·조회할 수 있고, 다른 댓글을 수정·삭제할 수 없습니다. 댓글 삭제는 프로젝트 소유자가 Supabase Table Editor에서 합니다.
- 이전 버전에서 각 브라우저의 `gayComments`에 저장했던 댓글은 그대로 남아 있으며 자동으로 공개 업로드하지 않습니다.
- 편집 모드에서 내려받은 HTML에도 같은 연결 설정이 보존됩니다.

새 프로젝트로 옮기려면 `supabase-setup.sql`로 전용 표와 정책을 만들고 `SUPA`의 Project URL과 publishable 키를 바꿉니다. secret 또는 service_role 키는 HTML에 넣지 않습니다.
