#!/usr/bin/env fish

# DataDog agents - manually managed as they aren't in a format recognized by apm
mkdir -p ./agents/pup
set -l targets cicd logs traces usage-metering
set -l revision "v3.4.0"
for target in $targets
  set -l output_file "./agents/pup/$target.agent.md"
  curl -s "https://raw.githubusercontent.com/DataDog/pup/$revision/agents/$target.md" -o "$output_file"
end

# agynio/gh-pr-review - manually managed as the skill is in a non-standard directory
mkdir -p ./skills/gh-pr-review
set -l revision "d2c86f61c5709c567e8487ba82f04112a456c221"
set -l output_file "./skills/gh-pr-review/SKILL.md"
curl -s "https://raw.githubusercontent.com/agynio/gh-pr-review/$revision/SKILL.md" -o "$output_file"

# sync local agents/skills to apm.yml:
set -l local_deps "$(begin
  find ~/workspace/drowze-skills/agents/ -type f -name '*.agent.md'
  find ~/workspace/drowze-skills/skills/ -type f -name 'SKILL.md' -exec dirname {} \;
  find ~/workspace/drowze-skills/prompts/ -type f -name '*.md'
end | string replace "$HOME" '~' | string join ',')"

LOCAL_DEPS="$local_deps" yq -i '.dependencies.apm |= (strenv(LOCAL_DEPS) | split(",")) + map(select((type != "!!str") or (startswith("~/") | not)))' apm.yml
apm lock # write changes to apm.lock.yaml
