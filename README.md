# skills

The Claude Code skills I use.

| Skill | Use it for | By |
|---|---|---|
| `simple-ui` | What to remove from a screen, copy, and how lists, dialogs, badges and loading states behave | me, based on ten UI rules from a set of slides (author unknown) |
| `better-ui` | Radius, shadows, image outlines and icons | [Jakub Krehel](https://github.com/jakubkrehel/skills) |
| `emil-design-eng` | Animation, press and hover states, component feel | [Emil Kowalski](https://github.com/emilkowalski/skills) |
| `tdd` | Test-first development | [Matt Pocock](https://github.com/mattpocock/skills) |

The copied skills have small edits, listed in [SOURCES.md](SOURCES.md), and keep their own MIT license in their folder.

## Install

```sh
git clone https://github.com/jln-dk/skills.git
./skills/install.sh
```

The clone can be anywhere. `install.sh` links each folder in `skills/` into `~/.claude/skills/`, where Claude
Code looks for personal skills. Because they are links, an edit in the clone is live in the next Claude Code
session. Run it again after a pull that adds, renames or deletes a skill, or if you move the clone. Set
`CLAUDE_SKILLS_DIR` to link somewhere else.

`~/.claude/skills/synced/` belongs to claude.ai (skills synced from the account) and is left alone.

## Adding a skill

Create `skills/<name>/SKILL.md` (frontmatter `name` and `description`, then the instructions), run
`./install.sh`, commit. For a skill from another repo, copy its folder and its license into `skills/`, and add a
row to `SOURCES.md`.

## License

[MIT](LICENSE) for my own files. The copied skills are under the MIT license in their folder.
