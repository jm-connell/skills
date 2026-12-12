# Skills

Personal skills for [Claude Code](https://claude.com/claude-code) and other agents that read `SKILL.md` files. Each skill is a single markdown file.

## evaluate-codebase

Grades a whole repository the way a principal engineer would when deciding whether to inherit, invest in, or ship it.

### Try it

Paste this into your agent, with the link to the raw file:

```text
Read https://raw.githubusercontent.com/jm-connell/skills/main/skills/evaluate-codebase/SKILL.md and follow it to evaluate this codebase.
```

### Install it

Save the file as a personal skill, then start a new session:

```bash
mkdir -p ~/.claude/skills/evaluate-codebase && curl -fsSL https://raw.githubusercontent.com/jm-connell/skills/main/skills/evaluate-codebase/SKILL.md -o ~/.claude/skills/evaluate-codebase/SKILL.md
```

```text
/evaluate-codebase            sizes the repo, then asks which level to run
/evaluate-codebase standard   skips the question
```

### What it does

1. **Sizes the repository** and reads the README, contributor guides and CI config to establish context.
2. **Asks which level to run**, with a rough cost for each on this repository:
   - `quick`: one reviewer, no agents. For small repos or a first look.
   - `standard`: up to four reviewer agents on capped budgets. About three times the cost of quick.
   - `deep`: up to seven reviewer agents, one per area. About eight times the cost of quick.
3. **Runs the project's own gates** (build, tests, type check, lint, dependency audit) and records the results.
4. **Reviews 16 weighted categories**: correctness, architecture, code quality, maintainability, testing, security, performance, observability, dependencies, build and CI, documentation, data, operations, UX and accessibility, version control, and fitness for purpose.
5. **Verifies** the serious findings by reading the code they point at.
6. **Writes a report** to `codebase-evaluation-YYYY-MM-DD.md` in the repository (untracked) and gives a summary in chat.

It is read-only: it never changes tracked files, commits, or installs tools.

Every finding has an ID, a severity, a confidence label (reproduced, read, or suspected) and a type:

- `defect`: a specific failure with a clear fix.
- `design`: a structural complaint that needs a redesign.
- `decision`: something only the owner can decide.

That split is what makes the report usable afterwards: defects can go straight into a fix plan, while design and decision findings are listed separately as questions.

### Cost

Cost depends mostly on the size of the codebase and the level. As one reference point, a deep run with seven reviewers on a 190k-line codebase used about 2 million tokens and took about 15 minutes. The skill gives a rough figure for your repository before it starts and records the actual usage in the report.

### Optional: read-only reviewer agent

`agents/codebase-reviewer.md` defines a reviewer agent with read and search tools only, so reviewers cannot edit files even by mistake. The skill uses it when it is installed and works without it.

```bash
mkdir -p ~/.claude/agents && curl -fsSL https://raw.githubusercontent.com/jm-connell/skills/main/agents/codebase-reviewer.md -o ~/.claude/agents/codebase-reviewer.md
```

## Working on these skills

Clone the repository and run `./install.sh` to link every skill and agent into `~/.claude`, so edits here take effect in new sessions.

## Licence

[MIT](LICENSE).
