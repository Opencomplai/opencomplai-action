#!/usr/bin/env bash
# Publish the check's artifact with `opencomplai push`.
#
# Env in:  OC_VERSION / OC_INSTALL_FROM (same meaning as in run.sh), ARTIFACT_FILE,
#          PUSH_KIND, OPENCOMPLAI_API_KEY (from the caller's secrets), and
#          OPENCOMPLAI_DASHBOARD_URL (the dashboard-url input wins when set).
# Never fails the job: a failed upload must not change the gate. It warns instead.
set -uo pipefail

if [ -z "${ARTIFACT_FILE:-}" ]; then
  echo "::warning::push skipped: opencomplai check wrote no artifact"
  exit 0
fi
# Fork pull requests get no secrets; that is expected, not an error.
if [ -z "${OPENCOMPLAI_API_KEY:-}" ] || [ -z "${OPENCOMPLAI_DASHBOARD_URL:-}" ]; then
  echo "::warning::push skipped: set OPENCOMPLAI_API_KEY (secret) and dashboard-url or OPENCOMPLAI_DASHBOARD_URL"
  exit 0
fi

if [ -n "${OC_INSTALL_FROM:-}" ]; then
  from="$OC_INSTALL_FROM"
else
  : "${OC_VERSION:?OC_VERSION must be an exact release such as 0.9.0}"
  from="opencomplai==${OC_VERSION}"
fi

if uvx --from "$from" opencomplai push "$ARTIFACT_FILE" --kind "${PUSH_KIND:-scan-status}"; then
  echo "Published to ${OPENCOMPLAI_DASHBOARD_URL}" >>"${GITHUB_STEP_SUMMARY:-/dev/null}"
else
  echo "::warning::opencomplai push failed (exit $?); the check result is unchanged"
fi
exit 0
