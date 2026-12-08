#!/usr/bin/env bash
# Pull the latest Booster Robotics code into upstream/ and record the
# upstream commits in platform.yaml. Run from the repository root.
# Copyright 2026 MiRobot Global Pty Ltd
# SPDX-License-Identifier: Apache-2.0
set -euo pipefail

cd "$(git rev-parse --show-toplevel)"
git update-index -q --refresh || true
if ! git diff-index --quiet HEAD --; then
  echo "Commit or stash local changes before syncing." >&2
  exit 1
fi

BRANCH=main
SUBTREES=(booster_robotics_sdk booster_train booster_deploy booster_robotics_sdk_ros2)
SUBMODULES=(booster_teleop booster_assets)

set_commit() {  # name sha -> update upstream_commit for that component in platform.yaml
  python3 - "$1" "$2" <<'PY'
import re, sys
name, sha = sys.argv[1], sys.argv[2]
text = open("platform.yaml").read()
pattern = re.compile(r"(- name: %s\n(?:    .*\n)*?    upstream_commit: )[0-9a-f]+" % re.escape(name))
text, n = pattern.subn(r"\g<1>" + sha, text)
if n != 1:
    sys.exit(f"platform.yaml: component {name} not found")
open("platform.yaml", "w").write(text)
PY
}

declare -A SHAS
for r in "${SUBTREES[@]}"; do
  url="https://github.com/BoosterRobotics/$r"
  sha=$(git ls-remote "$url" "refs/heads/$BRANCH" | cut -f1)
  echo "== $r @ ${sha:0:7}"
  git subtree pull --prefix="upstream/$r" "$url" "$BRANCH" --squash \
    -m "Sync upstream/$r with BoosterRobotics/$r@${sha:0:7}"
  SHAS["$r"]=$sha
done

for r in "${SUBMODULES[@]}"; do
  git submodule update --init --remote "upstream/$r"
  sha=$(git -C "upstream/$r" rev-parse HEAD)
  echo "== $r @ ${sha:0:7} (submodule)"
  SHAS["$r"]=$sha
done

# Update platform.yaml only after all subtree pulls (they need a clean tree).
for r in "${!SHAS[@]}"; do set_commit "$r" "${SHAS[$r]}"; done

git add platform.yaml upstream
if ! git diff --cached --quiet; then
  git commit -m "Update submodules and platform.yaml to latest Booster commits"
fi
echo "Sync complete."
