- Do not execute any non-read-only git commands (git mv, commit, push. git fetch, diff etc. are okay).

## Skill Management

When requested to install or register skills into the manifest given a list of skill names and a repository URL:
1. Parse the repository URL (e.g., `https://github.com/<owner>/<repo>`) into `<owner>/<repo>`.
2. Inspect the repository to identify the release ref (query GitHub releases/tags or default branch `main`) and locate each target skill's subpath (e.g., `skills/<skill_name>` or `""` if at repo root).
3. Add the skill entry to `skills.manifest.yaml`:
   ```yaml
   <skill_name>:
     repo: "<owner>/<repo>"
     ref: "<release-tag-or-branch>"
     path: "<path-inside-repo>"
     description: "<short description>"
   ```
4. Run `ag update <skill_name>` (or `ag update --dry-run <skill_name>` to verify) to download and install the skills.

## Writing

- You will likely use the `indonesia-eyd-writing-skill` to write the reports. The skill has some rules for you to write, but follow these custom rules:
    - Do not force localization: some technical terms might be better written in the source language using `\textit{}`. Do not force to localize these into indonesian equivalent words (example: 'data warehouse' instead of 'gudang data').
    - Do not write objects as doing an action. Example: "Dokumentasi P\&S menjabarkan kedua modul secara terpisah agar struktur data dan fungsi masing-masing mudah ditelusuri". Here, Dokumentasi P&S is an object, it should not do an action "menjabarkan", use passive voice instead: "dijabarkan menjadi", with the rest of the sentence adjusted.
    - Do not use semicolons in a paragraph, use it only to separate items in a list. In paragraphs, use commas instead.

## Conventions
### Code

- For comments, use `#` only, do not ever use `"""`.
- Do not ever write multiline comments. Max 3 lines of comments in a row, and each should use `#`.
- Do not use ordinal numbering for comments, simply omit them, the order is inferred from the order of the code (top-down).
