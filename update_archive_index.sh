#!/usr/bin/env bash
# ==============================================================================
# CYBERNEST HOLDINGS LLC // CYBERNEST LABS
# PUBLIC GITHUB REPOSITORY & LIVE ARCHIVE ENDPOINT VERIFIER
# ==============================================================================
set -euo pipefail
IFS=$'\n\t'

REPOS=(
  "BlackRouteWeb_Pub"
  "KwikLogPro_Pub"
  "NestPatch_Pub"
  "AutoD0rker_Pub"
  "NestComm_Pub"
  "NestLink_Pub"
)

echo "[INFO] Verifying CyberNest Labs public GitHub repositories and live main.zip endpoints..."
echo "--------------------------------------------------------------------------------"
printf "%-20s | %-10s | %-10s | %s\n" "REPOSITORY" "REPO_HTTP" "ZIP_HTTP" "DOWNLOAD URL"
echo "--------------------------------------------------------------------------------"

failures=0
for repo in "${REPOS[@]}"; do
  repo_url="https://github.com/auxk0rd03/${repo}"
  zip_url="${repo_url}/archive/refs/heads/main.zip"
  repo_code="$(curl -s -o /dev/null -w "%{http_code}" -L -I "${repo_url}" || echo "000")"
  zip_code="$(curl -s -o /dev/null -w "%{http_code}" -L -I "${zip_url}" || echo "000")"
  printf "%-20s | %-10s | %-10s | %s\n" "${repo}" "${repo_code}" "${zip_code}" "${zip_url}"
  if [[ "${repo_code}" != "200" || "${zip_code}" != "200" ]]; then
    failures=$((failures + 1))
  fi
done

echo "--------------------------------------------------------------------------------"
if [[ "${failures}" -gt 0 ]]; then
  echo "[FAIL] ${failures} endpoint check(s) did not return HTTP 200."
  exit 1
fi
echo "[OK] All 6 CyberNest Labs public GitHub repositories and live main.zip endpoints verified (HTTP 200)."
