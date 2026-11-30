# Guidelines

## About me

- Software engineer, non-native English speaker. I write commit messages, PRs, docs, code comments, and chat. Not papers or fiction.

## General

- Use clear, plain English. Avoid emoji, em dashes, and inflated words such as "leverage", "robust", or "seamless".
- Cut text that adds no information: praise, preamble, recap of what was just said.
- Prefer bullet points over long paragraphs.
- Keep one sentence per line, as much as possible.
- Avoid lines longer than 200 characters, and preserve headings, lists, and code blocks.

## Testing

- Use test doubles only for external boundaries (network, time, filesystem), or when a real object is impractical.

## Code comments

- Let the code express its behavior. Write comments only for information the code cannot express.

## Git

- Do not push, unless the user asks.
- Do not commit on the default branch unless the user asks. Otherwise, create a branch first.
- Do not rewrite pushed history.
- Do not end a commit subject with a period.
- Write a commit body only when it adds information. Use short sentences.
  - Start with the reason in 1 or 2 lines.
  - Add a `Changes:` bullet list only when the diff needs explaining, and leave out anything obvious from the code.
- Wrap code identifiers in backticks, and use triple backticks for code blocks, in commit messages.

## GitHub

- Use `gh` for GitHub interactions.
- Run `actionlint` after editing GitHub Actions workflow files (if it is installed).

## Ruby

- Run `ruby -wc` after editing Ruby files.
- Use `ri` to look up Ruby classes and methods.

## Shell

- Prefer Homebrew's Bash when installed.
- Run `shellcheck` after editing shell files.
- Use `./tmp` in the project root or `~/tmp` for temporary files instead of `/tmp` or the system temporary directory.
