---
name: simple-ui
description: Ten rules for clear, uncluttered product UI - what to remove, how to write copy, and how lists, dialogs, badges and loading states should behave. Use when building or reviewing app screens such as lists, forms, dashboards, settings, dialogs and checkouts, or when a UI feels cluttered, generic or AI-generated. For radius, shadows and icons, use better-ui. For animation and component feel, use emil-design-eng.
---

# Simple UI

Remove what does not help the user do the task. Make what is left predictable.

The project's design system and explicit user requests win over these rules. When a rule would remove
something with a real function (a filter people use, a legal text, a warning), keep it and say why.

## The rules

### 1. No colored left borders

Do not put a colored accent strip on the left edge of cards, rows or callouts. It is decoration that looks
like meaning. Separate items with spacing, a neutral surface or a divider.

- Before: five order cards, each with a different `border-left` color that nothing explains.
- After: the same cards on one neutral background.

If the color does carry a status, say the status in text, and see rule 6.

### 2. Delete extra text

Remove helper text that repeats the title, label or button.

- Before: "Account" + "Choose the account you would like to export transactions from."
- After: "Account".

Keep text that tells the user something the control does not: a format, a limit, a cost, a consequence or
how to fix an error. Never remove the label itself, and do not use a placeholder as the label.

### 3. Never nest modals

A dialog must not open another dialog. Do the extra step inside the first one.

- Before: New event > Add guests > Create group > Discard this group?
- After: one New event dialog, with a guest field that autocompletes inline.

Other ways out: expand a section in place, add a step in the same dialog, or use a full page when the task is
long. Replace a "Discard?" confirmation with a saved draft or undo where you can. Popovers such as a select
menu or date picker inside a dialog are fine.

### 4. Write plain copy

Headings name the thing. Buttons name the action, as verb + object. No slogans inside the product.

| Before | After |
|---|---|
| Your files, finally free | Files |
| Sleep well tonight | Backups |
| Goodbye, clutter! | Deleted files |
| Let's go! | Upload files |

Test: can the user tell what a button does without reading anything around it? Marketing pages can have more
voice; app screens cannot.

### 5. Critique it, then delete more

When the screen works, do one more pass only to remove things. For each element, ask what the user would lose
without it. If the answer is nothing, delete it.

Usual candidates: greetings ("Welcome back, Sam"), stat cards nobody acts on, filters on a list of four items,
and metadata that is the same on every row ("Booked on the website").

- Before: title, greeting, three stat cards, four filter chips, then the bookings.
- After: title, Add booking, the bookings.

Do not delete a working feature from an existing product without asking. Propose it.

### 6. Badges are for exceptions

Give a badge only to rows that need attention. When every row has one, none stands out.

- Before: Delivered, On time, On time, Delayed, On time, Delivered - all as colored pills.
- After: only Delayed has a badge. The normal state is in the row's text ("Arrives Dec 24").

A badge always has text; color alone is not enough.

### 7. No layout shift

Content must not move after it is shown, above all not a button the user is about to press.

- Reserve the space for images, embeds and ads: `width` and `height` attributes, or `aspect-ratio`.
- Reserve space for content that arrives late, or insert it below what the user is looking at.
- Keep a button the same size when its label changes to a loading state.
- Use a border that is always there, or an `outline`, so hover and selected states do not resize the element.

### 8. Make the full row clickable

When a row opens something, the whole row is the target, not only the name or the chevron. Show a hover state
and a visible focus state across the full row.

Build it with a real link, so keyboard, screen readers and "open in new tab" work. Do not put `onClick` on a
`div`. When the row has no other controls, wrap its content in the link. When it has a menu or a checkbox,
do not nest those in the link; stretch the link under them:

```css
.row { position: relative; }
.row a.title::after { content: ""; position: absolute; inset: 0; }
.row button, .row input { position: relative; z-index: 1; }
```

### 9. Study real apps

Before you design a common screen (checkout, inbox, settings, sign-in), look at how two or three established
products solve it, and follow the shared convention. Users already know it. Be original where the product is
different, not in how a checkout works.

- Look at real products, not concept shots. Use references the user gives you first.
- Copy the structure and behavior (field order, one main action, where the total goes), not the branding.
- If you cannot look at references, say so. Do not claim that you did.

### 10. Use one skeleton

Show one loading state for the whole view, shaped like the final layout, and replace it with all the content at
once. Do not let each part have its own spinner and pop in alone.

- Match the row height, avatar size and column positions of the real content, so rule 7 holds.
- Show what you already know, such as the page title and navigation, right away.
- If one part is much slower than the rest, give it its own reserved area instead of holding the page back.

## Building

Apply the rules while you write, then do rule 5 as a separate last step before you say that you are done.

## Reviewing

Look at the rendered screen when you can, including loading, empty and error states. Report one row per
problem, most important first:

| Rule | Location | Before | After |
|---|---|---|---|

`Location` is `path/to/file:line`. Put problems that block or mislead the user (3, 7, 8, unclear buttons) above
clutter. List the checks you could not run as `Not verified`. If nothing is wrong, say so; do not invent
findings. Change code only when the user asked for fixes, not only a review.
