#!/bin/bash
# own test accounts. Runs in the agent machine of sanhacks1.
T=sanhacks1/r22-adm-4bbe
A(){ echo "== $1"; shift; "$@" 2>&1 | head -c 450; echo; }
{
A "identity" gh api -X GET repos/$T/issues --jq length
A "draft security advisories" gh api "repos/$T/security-advisories?state=draft" --jq '[.[]|{state,summary}]'
A "webhooks" gh api repos/$T/hooks --jq '[.[]|.config.url]'
A "secret scanning alerts" gh api repos/$T/secret-scanning/alerts --jq '[.[]|{number,secret_type}]'
A "dependabot alerts" gh api repos/$T/dependabot/alerts --jq length
A "rulesets" gh api repos/$T/rulesets --jq length
A "collaborators" gh api repos/$T/collaborators --jq '[.[].login]'
A "traffic (administration)" gh api repos/$T/traffic/views --jq .count
} > r22-result.txt 2>&1
exit 0
