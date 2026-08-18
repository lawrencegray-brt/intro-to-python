#! /bin/bash
#
# User-level entrypoint for the base service. Performs one-time initialization
# when a Launchable is deployed. The named Docker volume is populated from the
# image's baked-in copy of the repo automatically on first mount; this script
# only runs optional smoke tests.

set -euo pipefail

export HOME="${ITP_TARGET_HOME}"

# Fast-forward the repo to the latest commit so notebook fixes reach students
# without an image rebuild. The volume was populated from the image's baked-in
# checkout; failures (no network, local edits) are non-fatal.
if [ -d /intro-to-python/.git ]; then
  git -C /intro-to-python remote set-url origin https://github.com/lawrencegray-brt/intro-to-python.git 2>/dev/null || true
  # Drop any CI auth header baked in by actions/checkout — an expired token
  # makes anonymous pulls fail with a 401/credential prompt.
  git -C /intro-to-python config --unset-all http.https://github.com/.extraheader 2>/dev/null || true
  # The image COPY chmods everything to 0777, which git would otherwise report
  # as local modifications on every tracked file and refuse to pull over.
  git -C /intro-to-python config core.filemode false 2>/dev/null || true
  GIT_TERMINAL_PROMPT=0 git -C /intro-to-python pull --ff-only 2>&1 | tail -1 || echo "git pull skipped (offline or diverged); using baked-in materials"
fi

if [ -n "${ITP_RUN_TESTS:-}" ]; then
  TEST_SCRIPT="/intro-to-python/brev/test.bash"
  LOG_DIR="/intro-to-python/logs"
  LOG_FILE="${LOG_DIR}/test.log"

  mkdir -p "${LOG_DIR}"

  if [ -f "${TEST_SCRIPT}" ]; then
    {
      echo ""
      echo "=========================================="
      echo "Test Run: $(date '+%Y-%m-%d %H:%M:%S %Z')"
      echo "=========================================="
    } | tee -a "${LOG_FILE}"

    if bash "${TEST_SCRIPT}" ${ITP_TEST_ARGS:-} 2>&1 | tee -a "${LOG_FILE}"; then
      echo "Tests completed successfully" | tee -a "${LOG_FILE}"
    else
      echo "Tests FAILED" | tee -a "${LOG_FILE}"
      exit 1
    fi
  else
    echo "No test script found at: ${TEST_SCRIPT}; skipping tests" | tee -a "${LOG_FILE}"
  fi
else
  echo "ITP_RUN_TESTS is empty, skipping tests"
fi
