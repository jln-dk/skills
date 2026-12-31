<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/banner-dark.svg">
  <img src="assets/banner-light.svg" width="100%" alt="An invoices screen loses its colored borders, extra badges, slogans and filler text, one rule at a time">
</picture>

AI-made interfaces tend to look the same: a colored stripe on every card, a badge on every row, and a sentence
explaining each button. These skills teach Claude Code to leave that out, and to get the details right in what
stays.

```sh
npx skills add jln-dk/skills
```

## The skills

| Skill | What Claude does with it | By |
|---|---|---|
| [**simple-ui**](skills/simple-ui/SKILL.md) | Removes what the user does not need, keeps what explains the screen, and makes the rest predictable | Me |
| [**instant-ui**](skills/instant-ui/SKILL.md) | Makes loading, saving, searching and navigating feel instant, and says when a trick is the wrong fix | Me, after [Vox](https://x.com/Voxyz_ai/status/2138356949754286327) |
| [**better-ui**](skills/better-ui/SKILL.md) | Gets radius, shadows, image outlines and icons right, with exact values | [Jakub Krehel](https://github.com/jakubkrehel/skills) |
| [**emil-design-eng**](skills/emil-design-eng/SKILL.md) | Makes motion, press and hover states feel good | [Emil Kowalski](https://github.com/emilkowalski/skills) |
| [**tdd**](skills/tdd/SKILL.md) | Writes one failing test, makes it pass, repeats | [Matt Pocock](https://github.com/mattpocock/skills) |

The copied skills have small edits, so the design skills work as a set and each one knows when to hand over to
another. If you want only one of the copied skills, get it from its author.

## The ten rules of simple-ui

1. **No colored left borders.** They look like meaning, but have none.
2. **Delete text that repeats, keep text that explains.** If the label says it, the helper text should not.
3. **Never nest modals.** Do the extra step inside the first one.
4. **Write plain copy.** "Backups", not "Sleep well tonight".
5. **Critique it, delete more, then check what you lost.** Put back what the user now has to guess.
6. **Badges are for exceptions, states are not.** A calm check says "Working". Only "Down" shouts.
7. **No layout shift.** Nothing moves after it is shown, least of all a button.
8. **Make the full row clickable.** With a real link, not a `div` with `onClick`.
9. **Study real apps.** Users already know how a checkout works.
10. **Use one skeleton.** One loading state in the shape of the page, not ten spinners.

The [full skill](skills/simple-ui/SKILL.md) has the before and after for the rules, and says when to break them.
The rules come from a set of slides whose author I do not know. If they are yours,
[tell me](https://github.com/jln-dk/skills/issues) and I will credit you.

## Try it

Claude picks the right skill from what you ask. You can also name one:

```text
/simple-ui review the settings page
/instant-ui find what feels slow in the checkout
/better-ui polish this card
/emil-design-eng why does this dropdown feel slow?
/tdd add a discount code to the checkout
```

## Other ways to install

Pick one. Installing in two ways gives you every skill twice.

<details>
<summary><b>As a Claude Code plugin</b></summary>

```text
/plugin marketplace add jln-dk/skills
/plugin install jln-skills@jln-dk
```

The skills then have the plugin name in front, such as `/jln-skills:simple-ui`.

</details>

<details>
<summary><b>Only one skill</b></summary>

```sh
npx skills add jln-dk/skills --skill simple-ui
```

</details>

<details>
<summary><b>From a clone, to edit the skills yourself</b></summary>

```sh
git clone https://github.com/jln-dk/skills.git
./skills/install.sh
```

`install.sh` links each skill into `~/.claude/skills/`, so an edit in the clone is live in your next session. Run it
again after a pull that adds, renames or deletes a skill, or if you move the clone. Set `CLAUDE_SKILLS_DIR` to link
somewhere else.

</details>

## License

[MIT](LICENSE). The copied skills keep their author's MIT license in their folder. My edits to them are listed in
[SOURCES.md](SOURCES.md).
