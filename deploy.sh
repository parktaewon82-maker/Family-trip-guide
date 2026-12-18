#!/usr/bin/env bash
# 가족 여행 가이드 — GitHub Pages 배포 스크립트
# 사용법:  bash deploy.sh
# 전제: ① GitHub 계정에 family-trip-guide 저장소가 이미 있어야 함
#        ② 그 저장소가 Pickle의 GitHub 연결(설치)에 포함되어 있어야 함
#        (GitHub App 설치 토큰은 개인 계정에 저장소를 새로 만들 권한이 없습니다)
set -uo pipefail

OWNER="parktaewon82-maker"
REPO="Family-trip-guide"
BRANCH="main"
URL="https://${OWNER}.github.io/${REPO}/"
API_URL="https://api.github.com/repos/${OWNER}/${REPO}/pages"

cd "$(dirname "$0")" || exit 1

say() { printf '\n\033[1m%s\033[0m\n' "$*"; }

say "1/5  저장소 접근 확인"
if ! gh repo view "${OWNER}/${REPO}" --json name,visibility,viewerPermission 2>/tmp/ftg_err; then
  echo "✗ 저장소를 확인할 수 없습니다: ${OWNER}/${REPO}"
  echo "  사유: $(cat /tmp/ftg_err)"
  cat <<'EOS'
  → 해결:
    (1) https://github.com/new 에서 Repository name = Family-trip-guide,
        Public, "Add a README file" 체크 해제 후 Create repository
    (2) Pickle 앱 → GitHub 연결 설정에서 해당 저장소를 연결에 추가
        (또는 https://github.com/apps/pickle/installations/new 에서 저장소 선택)
EOS
  exit 2
fi

say "2/5  원격 저장소 연결 및 푸시"
git remote remove origin 2>/dev/null
git remote add origin "https://github.com/${OWNER}/${REPO}.git"
git push -u origin "${BRANCH}" || { echo "✗ 푸시 실패 (Code 권한 확인)"; exit 3; }
git ls-remote --heads origin "${BRANCH}"

say "3/5  GitHub Pages 활성화 (main 브랜치 루트)"
if gh api "${API_URL}" >/dev/null 2>&1; then
  echo "· 이미 활성화되어 있습니다. 소스를 main 루트로 갱신합니다."
  gh api -X PUT "${API_URL}" -f "source[branch]=${BRANCH}" -f "source[path]=/" >/dev/null 2>&1 || true
elif gh api -X POST "/repos/${OWNER}/${REPO}/pages" \
      -f "source[branch]=${BRANCH}" -f "source[path]=/" >/dev/null 2>/tmp/ftg_pages_err; then
  echo "· Pages 활성화 요청 성공"
else
  echo "✗ Pages 자동 활성화 실패"
  echo "  사유: $(cat /tmp/ftg_pages_err 2>/dev/null)"
  cat <<EOS
  → 해결(30초): https://github.com/${OWNER}/${REPO}/settings/pages
     Build and deployment → Source: "Deploy from a branch" → Branch: main / (root) → Save
     저장하면 1~2분 뒤 ${URL} 에서 열립니다.
EOS
fi

say "4/5  빌드 상태 확인 (최대 3분)"
for i in $(seq 1 18); do
  STATUS=$(gh api "${API_URL}" --jq '.status' 2>/dev/null || echo "unknown")
  echo "  [$i] status=${STATUS}"
  [ "$STATUS" = "built" ] && break
  sleep 10
done

say "5/5  실제 접속 확인 (HTTP 상태)"
CODE=$(curl -s -o /dev/null -w '%{http_code}' -L "${URL}")
echo "  ${URL} → HTTP ${CODE}"
if [ "$CODE" = "200" ]; then
  echo "✓ 배포 완료"
else
  echo "· 아직 반영 전일 수 있습니다. 1~2분 뒤 다시 확인하세요."
fi

echo
echo "색인 요청용 URL:"
echo "  ${URL}"
echo "  ${URL}sitemap.xml"
echo "  ${URL}llms.txt"
