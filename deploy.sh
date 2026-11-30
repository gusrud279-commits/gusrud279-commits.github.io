#!/bin/sh
# 레떼네 오피스 — GitHub push helper.
# 사용법:
#   sh deploy.sh                # 기본: lete-office 저장소
#   sh deploy.sh <owner>/<repo>
# 전제: 사용자가 저장소를 먼저 만들어 두어야 합니다 (GitHub App은 저장소 생성 권한이 없음).
set -e
cd "$(dirname "$0")"
REPO="${1:-gusrud279-commits/lette-office}"
git remote remove origin 2>/dev/null || true
git remote add origin "https://github.com/${REPO}.git"
gh api "repos/${REPO}" --jq '.full_name + " | private=" + (.private|tostring)' || {
  echo "!! 저장소를 읽을 수 없습니다: ${REPO}"
  echo "   - 저장소가 아직 없거나, Pickle GitHub App 설치 범위(select repositories)에 포함되지 않았습니다."
  exit 1
}
git push -u origin main
echo "pushed -> https://github.com/${REPO}"
