---
name: instant-ui
description: "Twenty techniques that make an app feel instant - optimistic updates, undo, prefetching, showing cached data first, streaming, lazy loading, list virtualization, progress and background jobs - with when to use each one and when not to. Use when building or reviewing how an app loads, saves, searches or navigates, or when it feels slow, laggy or unresponsive. For the easing and feel of an animation, use emil-design-eng. For what to remove and how screens behave, use simple-ui."
---

# Instant UI

Answer every action at once, do slow work before the user waits for it, and be honest about the waits that are left.

Feeling fast is not the same as being fast. These techniques hide a wait; they do not fix a slow query, a missing
index or a huge bundle. If the cause is cheap to fix, fix it first.

Pick the few techniques that fit the slow moments the app has. Do not apply all twenty. Use what the framework and
libraries in the project already offer (link prefetching, query caching, transitions) before you write your own.
The project's conventions and explicit user requests win over these rules.

## Which one to use

| The user | Use |
|---|---|
| Taps, and nothing seems to happen | 1, 2 |
| Has to confirm the same thing again and again | 3 |
| Waits for search or has to hunt for an action | 4, 5 |
| Waits after choosing a file, a link or the next item | 6, 7, 8 |
| Opens a screen and sees nothing | 9, 10, 11, 12 |
| Scrolls a long list or page, and it stutters | 13, 14 |
| Sees a flash or a jump | 15, 16, 17 |
| Has to wait, whatever you do | 18, 19, 20 |

How long the wait is decides what to show:

| Wait | Show |
|---|---|
| Under 0.1 s | The result. No loading state |
| 0.1 to 1 s | That the action was received. Hold back a spinner or bar for about 300 ms, so it does not flash |
| 1 to 10 s | A loading state. After about 3 s, the real steps (18) |
| Over 10 s | Progress and time left (19), and let the user leave (20) |

## Answer at once

### 1. Pressed state

Every button changes visibly within 100 ms, while it is being pressed. If the work takes longer than a second, show
progress in the button.

- Ignore a second press until the first one is done. For anything that creates or charges, let the server reject the
  duplicate too, for example with an idempotency key.
- Make the button work again if the action fails.
- Keep its size when the label changes.

### 2. Optimistic update

Show the result right away, save in the background, and roll back if the save fails.

- Good for: likes, renames, reordering, sent messages, toggles.
- Not for: payments, bookings, or anything that cannot be undone or that the server often refuses.
- Roll back only the change that failed, not newer changes made after it. Say what happened in one short line, and
  keep what the user typed.
- A refetch that was already running can overwrite the new value. Cancel it, or ignore its answer.

### 3. Undo instead of "Are you sure?"

Do the action, then offer Undo for at least 5 seconds.

- Hide or mark the item as deleted, and erase it later. Undo must bring back everything, attachments and relations
  too.
- Pause the timer while the message has hover or focus. Give a second way back, such as a trash, for users who miss it.
- Still ask first when the action cannot be undone.

### 4. Search while they type

Search about 150 ms after the last key, without a button.

- Keep the old results until the new ones arrive. Do not clear the list on every key.
- Cancel or ignore answers to an older query, or a slow one will replace the right results.
- When each search is expensive, wait longer or require a few characters.

### 5. Command palette

In an app that people use for hours, open one menu with Cmd+K or Ctrl+K that finds every page and action.

- List only what this user may do.
- Show each shortcut next to its action, so people learn it. Results appear within 100 ms.
- Open it without an animation. Also give it a visible button; a shortcut nobody knows about helps nobody.
- Skip it for a small app or one used mostly on a phone.

## Start early

### 6. Upload on select

Start the upload when the user picks the file, while they fill in the rest of the form.

- On save, attach the finished file, or wait for the rest of it.
- Keep the file private until then, and delete files that are never saved.
- The same idea works for other slow steps: resize, validate or look up a price one step before it is needed.

### 7. Prefetch on intent

Load the next page when the pointer rests on its link for about 100 ms, gets keyboard focus, or a finger touches it.

- Only that link, not every link on the page.
- Never prefetch a URL that changes something, such as log out or delete. Such actions should not be plain links.
- Skip it when the user has asked to save data.

### 8. Prefetch the next items

In a gallery, feed or player, load the next two or three items while the user looks at this one.

- Load only one on a slow connection, and only the start of a video.
- Let go of items far behind, so memory does not grow.
- Fetch the next page of a list before the user reaches the end.

## Show something sooner

### 9. Last known data first

Open with the data from last time, then refresh it quietly (stale-while-revalidate).

- Do not move what the user is reading. Offer new items ("3 new") instead of pushing them in.
- Show the age, or wait for fresh data, where an old value misleads: prices, stock, balances, permissions.
- Store it per user, leave out secrets and payment data, and clear it on sign-out.

### 10. Skeleton in the shape of the page

Replace a blank page or a full-page spinner with a skeleton that has the same boxes in the same sizes.

- Follow rule 10 in `simple-ui`: one skeleton for the view, replaced at once. Only a part that is much slower
  than the rest loads alone, in space reserved for it.
- Skip the skeleton when there is cached data to show (9), or when the content comes within about 300 ms.

### 11. Stream long answers

Show text while it is generated, above all from an AI model.

- Show within a second that it has started.
- Do not pull the user down if they have scrolled up to read.
- Add a Stop button that also stops the work on the server.

### 12. Blurred image first

Show a tiny blurred copy or the main color in the image's place, then fade in the real one over about 200 ms.

- Send the placeholder with the page, not as another request.
- Make it for existing images too, not only new uploads.
- Do not fade an image that is already cached. Do not use this for images with transparency.

## Load less

### 13. Draw only the visible rows

For lists that can grow to hundreds of rows, render the rows on screen plus a few above and below.

- Restore the scroll position when the user comes back.
- The browser's own find, printing and some screen reader navigation miss rows that are not drawn. Offer a search
  that covers all rows.
- Try paging or `content-visibility: auto` first. They are simpler and often enough.

### 14. What they see first, first

Load what the first screen needs, and the rest when the user gets near it or opens it.

- Later: comments, recommendations, maps, charts, chat widgets, closed tabs and dialogs.
- Never lazy-load the main image of the first screen; that makes it slower. Give it high priority.
- Measure before and after. Many small requests can be slower than one.

## Move without flashes

### 15. Keep the old page

Leave the current page up until the next one is ready, instead of a blank screen in between.

- Show a thin bar at the top if it takes more than about 300 ms.
- Swap everything in one change. If loading fails, stay on the page and say so.
- For waits over about a second, go to the new page and show its skeleton (10).

### 16. Nothing jumps

Follow rule 7 in `simple-ui`: reserve the space for images, embeds, ads and banners before they load. Keep
Cumulative Layout Shift (CLS) under 0.1, on phone and desktop.

### 17. Transition that covers the wait

For a move between two screens, start the animation and the loading at the same moment.

- Keep it under 300 ms, and never make a finished screen wait for the animation.
- Show the skeleton if the content is not there when the animation ends.
- No animation for actions from the keyboard. Respect `prefers-reduced-motion`.
- Take easing and duration from `emil-design-eng`.

## Be honest about long waits

### 18. Show the real steps

For waits over about 3 seconds, name what is happening and tick it off, such as "Checked 12 stores". Show partial
results as they come.

Never invent steps or run them on a timer. If the work stops, the ticks must stop.

### 19. Say how much is left

For waits over about 10 seconds, show a count or the time left ("14 of 20 photos").

- Calculate it from real progress, and round the time up. A number that grows is worse than no number.
- If you cannot know, show the current step instead (18).

### 20. Let them keep working

Run uploads, exports and other long jobs in the background, with a small panel in the corner.

- The job survives moving to another page. The rest of the app stays usable.
- Offer Retry if it fails. When it is done, say so and link to the result.
- Warn before the tab closes only if closing it would stop the job.

## Building

Find the slow moments first: go through the main flow on a throttled connection and note every place where the user
waits, sees nothing or sees something move. Fix the most used flow first. For each technique you add, also build
what happens when it goes wrong: the save fails, the answer comes late, the user leaves.

Test on a slow connection, and once with the network turned off halfway.

## Reviewing

Report one row per problem, most important first:

| Technique | Location | Now | Change |
|---|---|---|---|

`Location` is `path/to/file:line`. Put wrong or lost data (a failed save without rollback, a double submit, cached data
left after sign-out, a late answer that wins) above anything that is only slow. Say where the real fix is a faster
backend or a smaller bundle. Name the techniques that do not fit this app in one line. List what you could not run as
`Not verified`. If nothing is wrong, say so; do not invent findings. Change code only when the user asked for fixes,
not only a review.
