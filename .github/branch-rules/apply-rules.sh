#!/usr/bin/env bash
# Run this script once after: gh auth login
# It creates GitHub Rulesets on goadnext/adnext-template-springboot

set -euo pipefail
REPO="goadnext/adnext-template-springboot"

echo "==> Creating branch naming ruleset (gitflow + UWP-XXXXX)..."
gh api repos/$REPO/rulesets \
  --method POST \
  --header "Accept: application/vnd.github+json" \
  --input - <<'RULE1'
{
  "name": "Gitflow branch naming enforcement",
  "target": "branch",
  "enforcement": "active",
  "conditions": {
    "ref_name": {
      "include": ["~ALL"],
      "exclude": []
    }
  },
  "rules": [
    {
      "type": "branch_name_pattern",
      "parameters": {
        "name": "Only gitflow branches allowed",
        "negate": false,
        "operator": "regex",
        "pattern": "^(main|develop|feature\\/UWP-[0-9]{5}|hotfix\\/UWP-[0-9]{5}|release\\/UWP-[0-9]{5})$"
      }
    }
  ]
}
RULE1

echo "==> Protecting 'main' branch (require PR, no direct push)..."
gh api repos/$REPO/rulesets \
  --method POST \
  --header "Accept: application/vnd.github+json" \
  --input - <<'RULE2'
{
  "name": "Protect main",
  "target": "branch",
  "enforcement": "active",
  "conditions": {
    "ref_name": {
      "include": ["refs/heads/main"],
      "exclude": []
    }
  },
  "rules": [
    { "type": "deletion" },
    { "type": "non_fast_forward" },
    {
      "type": "pull_request",
      "parameters": {
        "required_approving_review_count": 1,
        "dismiss_stale_reviews_on_push": true,
        "require_code_owner_review": false,
        "require_last_push_approval": false,
        "required_review_thread_resolution": false
      }
    }
  ]
}
RULE2

echo "==> Protecting 'develop' branch (require PR, no direct push)..."
gh api repos/$REPO/rulesets \
  --method POST \
  --header "Accept: application/vnd.github+json" \
  --input - <<'RULE3'
{
  "name": "Protect develop",
  "target": "branch",
  "enforcement": "active",
  "conditions": {
    "ref_name": {
      "include": ["refs/heads/develop"],
      "exclude": []
    }
  },
  "rules": [
    { "type": "deletion" },
    { "type": "non_fast_forward" },
    {
      "type": "pull_request",
      "parameters": {
        "required_approving_review_count": 1,
        "dismiss_stale_reviews_on_push": true,
        "require_code_owner_review": false,
        "require_last_push_approval": false,
        "required_review_thread_resolution": false
      }
    }
  ]
}
RULE3

echo "Done. All rulesets applied to $REPO."
