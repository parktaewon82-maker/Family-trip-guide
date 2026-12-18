# 국내 가족 여행 가이드 (Family-trip-guide)

성인 2명 + 자녀 2명(4인 가족) 기준 국내 여행지 5곳의 **숙소 비교표·시간대별 동선·아이 동반 식당·체험·계절 팁**을 정리한 정적 사이트입니다. GitHub Pages로 배포되며, 검색엔진과 AI 에이전트 크롤러를 위해 `llms.txt` / `llms-full.txt` / `robots.txt` / `sitemap.xml`을 함께 제공합니다.

- 배포 주소: https://parktaewon82-maker.github.io/Family-trip-guide/
- 최종 정리: 2026-12-17

## 페이지

| 파일 | 내용 |
| --- | --- |
| `index.html` | 지역별 요약 비교표, 테마별 추천, 객실 구조 가이드, 계절 캘린더, 체크리스트, FAQ |
| `andong.html` | 안동 — 하회마을·병산서원·도산서원 동선, 숙소 4곳 |
| `gyeongju.html` | 경주 — 불국사·박물관·야경 동선, 보문단지 숙소 4곳 |
| `gangneung.html` | 강릉·속초 — 경포·안목·대포항·설악산 동선, 오션뷰 숙소 4곳 |
| `yeosu.html` | 여수 — 아쿠아플라넷·케이블카·향일암 동선, 온수풀 숙소 4곳 |
| `jeju.html` | 제주 — 2박 3일 동선, 리조트 4곳, 예산·날씨 |
| `llms.txt` / `llms-full.txt` | AI 에이전트용 요약 / 전체 데이터(마크다운) |
| `robots.txt` / `sitemap.xml` | 크롤러 허용 정책 / 사이트맵 |
| `404.html` | 오류 페이지 |
| `assets/style.css` | 공통 스타일 |

## 구조 원칙

- 순수 정적 파일(HTML/CSS)만 사용. 빌드 도구 없음. 상대 경로만 사용해 하위 경로 배포(`/Family-trip-guide/`)에서도 동작.
- 모든 페이지 `<head>`에 `<!-- clue-verification-placeholder -->` 주석이 있어, 광고 네트워크(`clue.ad`) 소유 확인 메타 태그·스크립트를 그 자리에 붙일 수 있습니다.
- 표는 `table-wrap`으로 감싸 모바일에서 가로 스크롤. 인쇄 시 헤더·내비게이션 숨김.

## 데이터 갱신

가격대·운영 시간은 2026년 12월 공개 정보 기준입니다. 갱신 시 해당 페이지의 표와 `llms.txt`, `llms-full.txt`의 같은 항목을 함께 수정하고, 각 페이지의 "최종 정리" 날짜를 바꿔 주세요.
