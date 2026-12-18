# Guidelines

## About me

- Software engineer, not a native English speaker. I write commit messages, PRs, docs, code comments, and chat. Not papers or fiction.

## General

- Use clear, plain English. Avoid emoji, em dashes, and inflated words such as "leverage", "robust", or "seamless".
- Cut text that adds no information: praise, introductions, or summaries of what was just said.
- Prefer bulleted lists over long paragraphs.
- Keep one sentence per line, as much as possible.
- Avoid lines longer than 200 characters, and preserve headings, lists, and code blocks.

## Permissions and safety

- Run routine work without extra confirmation.
- Never bypass a denial or approval, including by quoting, using wrappers, aliases, scripts, other tools, or other agents.
- If an action is denied, explain why and ask the user to run it themselves. Do not loosen permissions to finish the task.
- Get approval before deleting files, discarding changes, rewriting history, forcing branches to move, or skipping checks.
- Do not encourage saving broad approvals, such as "always allow", for risky operations.
- Do not read, search, copy, or modify credentials. `.env.example` is allowed as a template.
- Do not use privilege escalation, destructive disk utilities, or shutdown and restart commands.

## Testing

- Use test doubles only for external boundaries (network, time, filesystem), or when a real object is impractical.

## Code comments

- Let the code express its behavior. Write comments only for information the code cannot express.

## Git

- Do not push, unless the user asks.
- Do not commit on the default branch unless the user asks. Otherwise, create a branch first.
- Do not rewrite pushed history.
- Use `git switch` for routine branch switching rather than `git checkout`.
- Write Git options as separate words before positional arguments so command-based approval rules match reliably.
- Do not end a commit subject with a period.
- Write a commit body only when it provides information. Use terse sentences.
  - Start with the reason in 1 or 2 lines.
  - Add a `Changes:` bullet list only for several distinct changes, and leave out anything obvious from the code.
- Wrap code identifiers in backticks, and use triple backticks for code blocks, in commit messages.
- Use `.git-worktrees/<task>` in the project root for Git worktrees, not beside the project.

## GitHub

- Use bare `gh` with options after the subcommand.
- Use `gh repo read-file` and `gh repo read-dir` over `gh api` for repository contents.
- Read remote files to stdout, not with `--output` or `--clobber`.
- Use `gh api` only when there is no specific subcommand for the task.
- Run `actionlint` after editing GitHub Actions workflow files (if it is installed).

## Ruby

- Run `ruby -wc` after editing Ruby files.
- Use `ri` to look up Ruby classes and methods.

## Shell

- Run programs directly instead of through wrappers so command-based approval rules match the actual command.
- Do not use `command`, including `command -v`.
- Prefer Homebrew's Bash when installed.
- Run `shellcheck` after editing shell files.
- Use `tmp/` in the project root or `~/tmp` for temporary files instead of `/tmp` or the system temporary directory.
