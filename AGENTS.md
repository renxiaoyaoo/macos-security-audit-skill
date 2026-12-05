# Repository guide

- Each directory under `skills/` is independently installable and starts with `SKILL.md`.
- Preserve vendor-neutral instructions. Keep machine-specific data and logs outside this repository.
- Run `ruby scripts/validate-skills.rb` and `git diff --check` before publishing or proposing changes. Validation is structural and does not perform maintenance on the host.
