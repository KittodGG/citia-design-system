---
title: Icon button
group: components
category: actions
order: 4
summary: A square or round button that shows only an icon. Four styles, seven tones, five sizes, a badge slot, a DS tooltip and an accessible name.
source: TPS app.css .ds-icon-btn, .ds-chrome-btn
---

An icon button replaces the label with a glyph when the meaning is well known and space is short: close, copy, refresh, more. It always has an accessible name and a tooltip. Use a [button](./button.md) with text when the action is new to the user, a [toggle](./toggle.md) when the icon button switches on and off, and a [floating action button](./fab.md) for the one main action of a screen.

## Examples

### Styles

Standard is a plain glyph. Filled, tonal and outlined add emphasis in that order.

```html preview title="Standard, filled, tonal, outlined"
<div class="ds-actions is-start">
  <button type="button" class="ds-icon-button" aria-label="Edit invoice" data-ds-tooltip="Edit invoice" data-ds-tooltip-named><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-pencil"></use></svg></button>
  <button type="button" class="ds-icon-button is-filled" aria-label="Add a line item" data-ds-tooltip="Add a line item" data-ds-tooltip-named><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-plus"></use></svg></button>
  <button type="button" class="ds-icon-button is-tonal" aria-label="Share" data-ds-tooltip="Share" data-ds-tooltip-named><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-share"></use></svg></button>
  <button type="button" class="ds-icon-button is-outlined" aria-label="Download PDF" data-ds-tooltip="Download PDF" data-ds-tooltip-named><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-download"></use></svg></button>
  <button type="button" class="ds-icon-button is-tonal is-danger" aria-label="Delete draft" data-ds-tooltip="Delete draft" data-ds-tooltip-named><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-trash"></use></svg></button>
</div>
```

### Tones

A `btn-*` tone class colours every style: the glyph of standard and outlined (and the edge of outlined), the tint of tonal and the fill of filled. Hover, pressed and selected layers take the same colour, and the status tones (info, success, warning, error) also draw the focus ring in their colour. Up to version 2.0 the tone showed only on tonal and filled. `btn-accent` uses the same quiet teal as `btn-primary` for the glyph, layers, edge and tonal tint, so it differs from primary only when `is-filled` (the accent fill).

```html preview title="Tones and styles"
<div style="overflow-x:auto"><table style="border-collapse:separate;border-spacing:.5rem .5rem;font-size:.8125rem"><thead><tr><th scope="col" style="text-align:start;font-weight:600;padding-inline:.125rem">Tone</th><th scope="col" style="text-align:start;font-weight:600;padding-inline:.125rem">Standard</th><th scope="col" style="text-align:start;font-weight:600;padding-inline:.125rem">Outlined</th><th scope="col" style="text-align:start;font-weight:600;padding-inline:.125rem">Tonal</th><th scope="col" style="text-align:start;font-weight:600;padding-inline:.125rem">Filled</th><th scope="col" style="text-align:start;font-weight:600;padding-inline:.125rem">Focus</th></tr></thead><tbody>
<tr><th scope="row" style="text-align:start;font-weight:600;white-space:nowrap;vertical-align:middle;padding-inline-end:.5rem">Default</th><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-sm" aria-label="Edit" data-ds-tooltip="Edit" data-ds-tooltip-named><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-pencil"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-sm is-outlined" aria-label="Edit" data-ds-tooltip="Edit" data-ds-tooltip-named><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-pencil"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-sm is-tonal" aria-label="Edit" data-ds-tooltip="Edit" data-ds-tooltip-named><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-pencil"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-sm is-filled" aria-label="Edit" data-ds-tooltip="Edit" data-ds-tooltip-named><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-pencil"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-sm" aria-label="Edit" data-ds-tooltip="Edit" data-ds-tooltip-named data-ds-demo="focus"><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-pencil"></use></svg></button></td></tr>
<tr><th scope="row" style="text-align:start;font-weight:600;white-space:nowrap;vertical-align:middle;padding-inline-end:.5rem">Primary</th><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-sm btn-primary" aria-label="Edit" data-ds-tooltip="Edit" data-ds-tooltip-named><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-pencil"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-sm is-outlined btn-primary" aria-label="Edit" data-ds-tooltip="Edit" data-ds-tooltip-named><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-pencil"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-sm is-tonal btn-primary" aria-label="Edit" data-ds-tooltip="Edit" data-ds-tooltip-named><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-pencil"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-sm is-filled btn-primary" aria-label="Edit" data-ds-tooltip="Edit" data-ds-tooltip-named><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-pencil"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-sm btn-primary" aria-label="Edit" data-ds-tooltip="Edit" data-ds-tooltip-named data-ds-demo="focus"><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-pencil"></use></svg></button></td></tr>
<tr><th scope="row" style="text-align:start;font-weight:600;white-space:nowrap;vertical-align:middle;padding-inline-end:.5rem">Accent</th><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-sm btn-accent" aria-label="Edit" data-ds-tooltip="Edit" data-ds-tooltip-named><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-pencil"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-sm is-outlined btn-accent" aria-label="Edit" data-ds-tooltip="Edit" data-ds-tooltip-named><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-pencil"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-sm is-tonal btn-accent" aria-label="Edit" data-ds-tooltip="Edit" data-ds-tooltip-named><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-pencil"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-sm is-filled btn-accent" aria-label="Edit" data-ds-tooltip="Edit" data-ds-tooltip-named><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-pencil"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-sm btn-accent" aria-label="Edit" data-ds-tooltip="Edit" data-ds-tooltip-named data-ds-demo="focus"><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-pencil"></use></svg></button></td></tr>
<tr><th scope="row" style="text-align:start;font-weight:600;white-space:nowrap;vertical-align:middle;padding-inline-end:.5rem">Info</th><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-sm btn-info" aria-label="Details" data-ds-tooltip="Details" data-ds-tooltip-named><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-info"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-sm is-outlined btn-info" aria-label="Details" data-ds-tooltip="Details" data-ds-tooltip-named><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-info"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-sm is-tonal btn-info" aria-label="Details" data-ds-tooltip="Details" data-ds-tooltip-named><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-info"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-sm is-filled btn-info" aria-label="Details" data-ds-tooltip="Details" data-ds-tooltip-named><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-info"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-sm btn-info" aria-label="Details" data-ds-tooltip="Details" data-ds-tooltip-named data-ds-demo="focus"><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-info"></use></svg></button></td></tr>
<tr><th scope="row" style="text-align:start;font-weight:600;white-space:nowrap;vertical-align:middle;padding-inline-end:.5rem">Success</th><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-sm btn-success" aria-label="Activate" data-ds-tooltip="Activate" data-ds-tooltip-named><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-check-circle"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-sm is-outlined btn-success" aria-label="Activate" data-ds-tooltip="Activate" data-ds-tooltip-named><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-check-circle"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-sm is-tonal btn-success" aria-label="Activate" data-ds-tooltip="Activate" data-ds-tooltip-named><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-check-circle"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-sm is-filled btn-success" aria-label="Activate" data-ds-tooltip="Activate" data-ds-tooltip-named><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-check-circle"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-sm btn-success" aria-label="Activate" data-ds-tooltip="Activate" data-ds-tooltip-named data-ds-demo="focus"><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-check-circle"></use></svg></button></td></tr>
<tr><th scope="row" style="text-align:start;font-weight:600;white-space:nowrap;vertical-align:middle;padding-inline-end:.5rem">Warning</th><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-sm btn-warning" aria-label="Archive" data-ds-tooltip="Archive" data-ds-tooltip-named><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-archive"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-sm is-outlined btn-warning" aria-label="Archive" data-ds-tooltip="Archive" data-ds-tooltip-named><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-archive"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-sm is-tonal btn-warning" aria-label="Archive" data-ds-tooltip="Archive" data-ds-tooltip-named><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-archive"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-sm is-filled btn-warning" aria-label="Archive" data-ds-tooltip="Archive" data-ds-tooltip-named><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-archive"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-sm btn-warning" aria-label="Archive" data-ds-tooltip="Archive" data-ds-tooltip-named data-ds-demo="focus"><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-archive"></use></svg></button></td></tr>
<tr><th scope="row" style="text-align:start;font-weight:600;white-space:nowrap;vertical-align:middle;padding-inline-end:.5rem">Error</th><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-sm btn-error" aria-label="Delete" data-ds-tooltip="Delete" data-ds-tooltip-named><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-trash"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-sm is-outlined btn-error" aria-label="Delete" data-ds-tooltip="Delete" data-ds-tooltip-named><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-trash"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-sm is-tonal btn-error" aria-label="Delete" data-ds-tooltip="Delete" data-ds-tooltip-named><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-trash"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-sm is-filled btn-error" aria-label="Delete" data-ds-tooltip="Delete" data-ds-tooltip-named><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-trash"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-sm btn-error" aria-label="Delete" data-ds-tooltip="Delete" data-ds-tooltip-named data-ds-demo="focus"><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-trash"></use></svg></button></td></tr>
<tr><th scope="row" style="text-align:start;font-weight:600;white-space:nowrap;vertical-align:middle;padding-inline-end:.5rem">Danger</th><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-sm is-danger" aria-label="Delete" data-ds-tooltip="Delete" data-ds-tooltip-named><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-trash"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-sm is-outlined is-danger" aria-label="Delete" data-ds-tooltip="Delete" data-ds-tooltip-named><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-trash"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-sm is-tonal is-danger" aria-label="Delete" data-ds-tooltip="Delete" data-ds-tooltip-named><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-trash"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-sm is-filled is-danger" aria-label="Delete" data-ds-tooltip="Delete" data-ds-tooltip-named><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-trash"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-sm is-danger" aria-label="Delete" data-ds-tooltip="Delete" data-ds-tooltip-named data-ds-demo="focus"><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-trash"></use></svg></button></td></tr>
</tbody></table></div>
```

Choose the tone by what the action does, not by how important it is:

| Tone | Class | Actions |
| --- | --- | --- |
| Neutral | none (or `btn-neutral`) | View, copy, move, download, more |
| Primary | `btn-primary` | Edit, the main action of a row |
| Info | `btn-info` | Details, history, help |
| Warning | `btn-warning` | Risky but reversible: archive, suspend, reset |
| Success | `btn-success` | Enable, approve, restore |
| Error | `btn-error` or `is-danger` | Disable, delete, revoke; always behind a confirmation |

`is-success` is not a tone: on any button it is the success flash (a check glyph for 1.6 to 2 seconds).

### Sizes and shape

`is-xs` 28px, `is-sm` 32px, medium 40px, `is-lg` 48px, `is-xl` 56px. `is-round` makes a circle. On touch screens every size has a 44px hit area.

```html preview title="Sizes, square and round"
<div class="ds-actions is-start" style="align-items:center">
  <button type="button" class="ds-icon-button is-outlined is-xs" aria-label="Refresh"><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-refresh"></use></svg></button>
  <button type="button" class="ds-icon-button is-outlined is-sm" aria-label="Refresh"><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-refresh"></use></svg></button>
  <button type="button" class="ds-icon-button is-outlined" aria-label="Refresh"><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-refresh"></use></svg></button>
  <button type="button" class="ds-icon-button is-outlined is-lg" aria-label="Refresh"><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-refresh"></use></svg></button>
  <button type="button" class="ds-icon-button is-outlined is-xl" aria-label="Refresh"><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-refresh"></use></svg></button>
  <button type="button" class="ds-icon-button is-filled is-round" aria-label="Play"><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-play"></use></svg></button>
  <button type="button" class="ds-icon-button is-tonal is-round is-lg" aria-label="Pause"><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-pause"></use></svg></button>
</div>
```

### Badge

A count or a dot sits on the top corner. The accessible name carries the number, because the badge itself is `aria-hidden`.

```html preview title="Badge and dot"
<div class="ds-actions is-start" style="align-items:center">
  <button type="button" class="ds-icon-button is-outlined" aria-label="Notifications, 3 unread" data-ds-tooltip="Notifications" data-ds-tooltip-named>
    <svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-bell"></use></svg>
    <span class="ds-icon-button__badge" aria-hidden="true">3</span>
  </button>
  <button type="button" class="ds-icon-button is-outlined" aria-label="Messages, new" data-ds-tooltip="Messages" data-ds-tooltip-named>
    <svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-mail"></use></svg>
    <span class="ds-icon-button__badge is-dot" aria-hidden="true"></span>
  </button>
  <button type="button" class="ds-icon-button is-outlined" aria-label="Alerts, 12 need attention" data-ds-tooltip="Alerts" data-ds-tooltip-named>
    <svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-alert"></use></svg>
    <span class="ds-icon-button__badge is-error" aria-hidden="true">12</span>
  </button>
</div>
```

### Toggleable

`aria-pressed` turns it into a toggle. The selected style is a tonal fill and a 2px edge. Provide a pressed glyph when it helps.

```html preview title="Pressed"
<div class="ds-actions is-start">
  <button type="button" class="ds-icon-button is-outlined" data-ds-toggle aria-pressed="false" aria-label="Bookmark" data-ds-tooltip="Bookmark" data-ds-tooltip-named>
    <svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-bookmark"></use></svg>
  </button>
  <button type="button" class="ds-icon-button is-outlined" data-ds-toggle aria-pressed="true" aria-label="Star" data-ds-tooltip="Star" data-ds-tooltip-named>
    <svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-star"></use></svg>
  </button>
</div>
```

### Tooltip

An icon button shows its name in a DS [tooltip](./tooltip.md) after 500ms of hover and at once on keyboard focus. Put the same text in `aria-label` and `data-ds-tooltip`, and add `data-ds-tooltip-named` so the tooltip is not read a second time as a description. `<ds-icon-button>` writes all three from `label`. The native `title` is no longer used: it opens late, cannot be styled and does not appear on keyboard focus.

```html preview title="Tooltip, shortcut, placement and reason"
<div class="ds-actions is-start" style="padding-block:2.5rem">
  <button type="button" class="ds-icon-button" aria-label="Search" data-ds-tooltip="Search" data-ds-tooltip-named data-ds-tooltip-kbd="Ctrl K" aria-keyshortcuts="Control+K"><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-search"></use></svg></button>
  <button type="button" class="ds-icon-button btn-info" aria-label="Payment history of INV-2026-0418" data-ds-tooltip="Payment history of INV-2026-0418" data-ds-tooltip-named data-ds-tooltip-placement="bottom"><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-history"></use></svg></button>
  <button type="button" class="ds-icon-button btn-error" aria-label="Delete invoice INV-2026-0418" aria-disabled="true" aria-describedby="ib-reason-0418" data-ds-tooltip-title="Delete invoice INV-2026-0418" data-ds-tooltip="Paid invoices cannot be deleted" data-ds-tooltip-named><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-trash"></use></svg></button>
  <span id="ib-reason-0418" class="ds-visually-hidden">Paid invoices cannot be deleted</span>
</div>
```

An unavailable icon button keeps `aria-disabled="true"` (it stays focusable) and shows a rich tooltip: the name as the title and the reason as the text. Touch screens show no tooltips, so use glyphs people know; the accessible name still names the button for screen readers.

### Version 1 controls

`.ds-icon-btn` (36px, quiet teal, for dense tables) and `.ds-chrome-btn` (44px, no border, for top bars and dialogs) keep working and now share the same states.

```html preview title=".ds-icon-btn and .ds-chrome-btn"
<div class="ds-actions is-start" style="align-items:center">
  <a class="ds-icon-btn" href="#" aria-label="Edit project PRJ-1024" title="Edit project PRJ-1024"><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-pencil"></use></svg></a>
  <button type="button" class="ds-icon-btn is-danger" aria-label="Delete project PRJ-1024" title="Delete project PRJ-1024"><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-trash"></use></svg></button>
  <button type="button" class="ds-chrome-btn" aria-label="Go back" data-ds-back="/"><svg class="ds-icon is-lg" aria-hidden="true"><use href="#ds-icon-arrow-left"></use></svg></button>
  <button type="button" class="ds-chrome-btn" aria-label="Toggle theme" data-ds-theme-toggle><svg class="ds-icon is-lg" aria-hidden="true"><use href="#ds-icon-moon"></use></svg></button>
</div>
```

## States

```html preview title="Icon button states"
<div style="overflow-x:auto"><table style="border-collapse:separate;border-spacing:.25rem .5rem;font-size:.8125rem"><thead><tr><th></th><th scope="col" style="text-align:start;font-weight:600;padding-inline:.125rem">Rest</th><th scope="col" style="text-align:start;font-weight:600;padding-inline:.125rem">Hover</th><th scope="col" style="text-align:start;font-weight:600;padding-inline:.125rem">Focus</th><th scope="col" style="text-align:start;font-weight:600;padding-inline:.125rem">Pressed</th><th scope="col" style="text-align:start;font-weight:600;padding-inline:.125rem">Selected</th><th scope="col" style="text-align:start;font-weight:600;padding-inline:.125rem">Disabled</th><th scope="col" style="text-align:start;font-weight:600;padding-inline:.125rem">aria-disabled</th><th scope="col" style="text-align:start;font-weight:600;padding-inline:.125rem">Loading</th><th scope="col" style="text-align:start;font-weight:600;padding-inline:.125rem">Success</th></tr></thead><tbody>
<tr><th scope="row" style="text-align:start;font-weight:600;white-space:nowrap;vertical-align:middle;padding-inline-end:.5rem">Standard</th><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-sm" aria-label="Bookmark"><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-bookmark"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-sm" aria-label="Bookmark" data-ds-demo="hover"><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-bookmark"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-sm" aria-label="Bookmark" data-ds-demo="focus"><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-bookmark"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-sm" aria-label="Bookmark" data-ds-demo="pressed"><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-bookmark"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-sm" aria-label="Bookmark" aria-pressed="true"><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-bookmark"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-sm" aria-label="Bookmark" disabled><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-bookmark"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-sm" aria-label="Bookmark" aria-disabled="true"><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-bookmark"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-sm" aria-label="Bookmark" aria-busy="true"><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-bookmark"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-success is-sm" aria-label="Bookmark"><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-bookmark"></use></svg></button></td></tr>
<tr><th scope="row" style="text-align:start;font-weight:600;white-space:nowrap;vertical-align:middle;padding-inline-end:.5rem">Filled</th><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-filled is-sm" aria-label="Bookmark"><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-bookmark"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-filled is-sm" aria-label="Bookmark" data-ds-demo="hover"><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-bookmark"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-filled is-sm" aria-label="Bookmark" data-ds-demo="focus"><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-bookmark"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-filled is-sm" aria-label="Bookmark" data-ds-demo="pressed"><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-bookmark"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-filled is-sm" aria-label="Bookmark" aria-pressed="true"><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-bookmark"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-filled is-sm" aria-label="Bookmark" disabled><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-bookmark"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-filled is-sm" aria-label="Bookmark" aria-disabled="true"><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-bookmark"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-filled is-sm" aria-label="Bookmark" aria-busy="true"><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-bookmark"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-filled is-success is-sm" aria-label="Bookmark"><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-bookmark"></use></svg></button></td></tr>
<tr><th scope="row" style="text-align:start;font-weight:600;white-space:nowrap;vertical-align:middle;padding-inline-end:.5rem">Tonal</th><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-tonal is-sm" aria-label="Bookmark"><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-bookmark"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-tonal is-sm" aria-label="Bookmark" data-ds-demo="hover"><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-bookmark"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-tonal is-sm" aria-label="Bookmark" data-ds-demo="focus"><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-bookmark"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-tonal is-sm" aria-label="Bookmark" data-ds-demo="pressed"><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-bookmark"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-tonal is-sm" aria-label="Bookmark" aria-pressed="true"><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-bookmark"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-tonal is-sm" aria-label="Bookmark" disabled><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-bookmark"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-tonal is-sm" aria-label="Bookmark" aria-disabled="true"><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-bookmark"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-tonal is-sm" aria-label="Bookmark" aria-busy="true"><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-bookmark"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-tonal is-success is-sm" aria-label="Bookmark"><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-bookmark"></use></svg></button></td></tr>
<tr><th scope="row" style="text-align:start;font-weight:600;white-space:nowrap;vertical-align:middle;padding-inline-end:.5rem">Outlined</th><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-outlined is-sm" aria-label="Bookmark"><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-bookmark"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-outlined is-sm" aria-label="Bookmark" data-ds-demo="hover"><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-bookmark"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-outlined is-sm" aria-label="Bookmark" data-ds-demo="focus"><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-bookmark"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-outlined is-sm" aria-label="Bookmark" data-ds-demo="pressed"><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-bookmark"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-outlined is-sm" aria-label="Bookmark" aria-pressed="true"><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-bookmark"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-outlined is-sm" aria-label="Bookmark" disabled><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-bookmark"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-outlined is-sm" aria-label="Bookmark" aria-disabled="true"><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-bookmark"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-outlined is-sm" aria-label="Bookmark" aria-busy="true"><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-bookmark"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-outlined is-success is-sm" aria-label="Bookmark"><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-bookmark"></use></svg></button></td></tr>
<tr><th scope="row" style="text-align:start;font-weight:600;white-space:nowrap;vertical-align:middle;padding-inline-end:.5rem">Standard, error</th><td style="vertical-align:middle"><button type="button" class="ds-icon-button btn-error is-sm" aria-label="Delete"><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-trash"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button btn-error is-sm" aria-label="Delete" data-ds-demo="hover"><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-trash"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button btn-error is-sm" aria-label="Delete" data-ds-demo="focus"><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-trash"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button btn-error is-sm" aria-label="Delete" data-ds-demo="pressed"><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-trash"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button btn-error is-sm" aria-label="Delete" aria-pressed="true"><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-trash"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button btn-error is-sm" aria-label="Delete" disabled><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-trash"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button btn-error is-sm" aria-label="Delete" aria-disabled="true"><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-trash"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button btn-error is-sm" aria-label="Delete" aria-busy="true"><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-trash"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button btn-error is-success is-sm" aria-label="Delete"><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-trash"></use></svg></button></td></tr>
<tr><th scope="row" style="text-align:start;font-weight:600;white-space:nowrap;vertical-align:middle;padding-inline-end:.5rem">Danger</th><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-tonal is-danger is-sm" aria-label="Bookmark"><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-bookmark"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-tonal is-danger is-sm" aria-label="Bookmark" data-ds-demo="hover"><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-bookmark"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-tonal is-danger is-sm" aria-label="Bookmark" data-ds-demo="focus"><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-bookmark"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-tonal is-danger is-sm" aria-label="Bookmark" data-ds-demo="pressed"><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-bookmark"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-tonal is-danger is-sm" aria-label="Bookmark" aria-pressed="true"><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-bookmark"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-tonal is-danger is-sm" aria-label="Bookmark" disabled><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-bookmark"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-tonal is-danger is-sm" aria-label="Bookmark" aria-disabled="true"><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-bookmark"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-tonal is-danger is-sm" aria-label="Bookmark" aria-busy="true"><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-bookmark"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-tonal is-danger is-success is-sm" aria-label="Bookmark"><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-bookmark"></use></svg></button></td></tr>
</tbody></table></div>
```

```html preview title="Version 1 and chrome states"
<div class="ds-actions is-start" style="align-items:center">
  <button type="button" class="ds-icon-btn" aria-label="Edit"><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-pencil"></use></svg></button>
  <button type="button" class="ds-icon-btn" aria-label="Edit" disabled><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-pencil"></use></svg></button>
  <button type="button" class="ds-icon-btn" aria-label="Refreshing" aria-busy="true"><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-refresh"></use></svg></button>
  <button type="button" class="ds-chrome-btn" aria-label="Menu" aria-expanded="true"><svg class="ds-icon is-lg" aria-hidden="true"><use href="#ds-icon-menu"></use></svg></button>
  <button type="button" class="ds-chrome-btn" aria-label="Menu" disabled><svg class="ds-icon is-lg" aria-hidden="true"><use href="#ds-icon-menu"></use></svg></button>
</div>
```

| State | Trigger | Appearance |
| --- | --- | --- |
| Rest | None | Standard: glyph only. Filled: teal fill. Tonal: 12% tint. Outlined: 1px edge |
| Hover | Pointer over, on devices that hover | State layer 6% (10% on filled); 150ms |
| Focus-visible | Keyboard focus | 2px `--ds-focus` ring, 2px offset; info, success, warning and error tones draw it in the tone colour |
| Pressed | Pointer down | Layer 10% (16% on filled), scale 0.97 over 120ms |
| Selected | `aria-pressed="true"` | Tonal fill, tone colour, 2px edge |
| Disabled | `disabled` | 55% opacity, `not-allowed`, no hover or press |
| aria-disabled | `aria-disabled="true"` | Same look, focusable, reason in the tooltip and a description |
| Loading | `aria-busy="true"` | Spinner replaces the glyph in the same box; clicks blocked |
| Success | `.is-success`, `.is-copied` | Tonal green with a check glyph for 1.6 to 2 seconds; `data-ds-copy` applies it |
| Tone | `btn-primary`, `btn-info`, `btn-success`, `btn-warning`, `btn-error`, `btn-neutral`, `btn-accent` | Standard and outlined: glyph, layers and edge in the tone text colour. Tonal: tone tint. Filled: tone fill |
| Danger | `.is-danger` | Error text colour in every state |
| Tooltip | Hover 500ms, keyboard focus | The label in a DS tooltip; no native `title` |
| Reduced motion | `prefers-reduced-motion` | No press scale; spinner becomes a dotted ring |

## Anatomy

- `.ds-icon-button`: the control (`button`, `a`, `summary`), a square box.
- Style: none (standard), `is-filled`, `is-tonal`, `is-outlined`. Tone: `btn-primary`, `btn-info`, `btn-success`, `btn-warning`, `btn-error`, `btn-neutral`, `btn-accent`, or `is-danger`. Not `is-success`: that is the success flash.
- Size: `is-xs`, `is-sm`, medium, `is-lg`, `is-xl`. Shape: `is-round`.
- `.ds-icon`: the glyph (14px, 16px, 18px, 20px, 24px by size).
- `.ds-icon-button__badge`: count or dot, `is-dot`, `is-error`. Always `aria-hidden`.
- Tooltip: `data-ds-tooltip` with the label, `data-ds-tooltip-named`; optional `data-ds-tooltip-kbd`, `data-ds-tooltip-placement`.
- Version 1: `.ds-icon-btn` (36px), `.ds-chrome-btn` (44px).

## Usage

- Use a glyph people know: close, copy, search, refresh, more, delete. For anything else write a label.
- Give every icon button an `aria-label` that names the action and the object ("Delete invoice INV-2026-0418"), and the same text in `data-ds-tooltip` with `data-ds-tooltip-named`. `<ds-icon-button>` does both from `label`.
- Pick the tone by the effect of the action (see Tones). Keep most icon buttons neutral; colour at most 2 per row or toolbar.
- Keep targets 24px or larger on desktop. Prefer `is-sm` or medium; use `is-xs` only in dense toolbars.
- Put a count in the badge only when it is under 100; show `99+` above that.
- Do not use an icon button for the single most important action on a page; use a labelled [button](./button.md) or a [FAB](./fab.md).
- Do not rely on colour for meaning: a red icon button still needs the right glyph and name.

## Accessibility

- The accessible name comes from `aria-label`. The DS tooltip shows the same text on hover and on keyboard focus; `data-ds-tooltip-named` keeps `tooltip.js` from adding it again as `aria-describedby`.
- With `aria-disabled`, the reason is a hidden description (`aria-describedby`) and the second line of the tooltip.
- Tooltips do not open on touch. The name is still announced by screen readers, but sighted touch users see only the glyph: keep to glyphs people know.
- A badge is decorative. Put its number in the name ("Notifications, 3 unread") so screen readers hear it.
- A toggling icon button uses `aria-pressed` and keeps the same name in both states ("Bookmark", not "Remove bookmark").
- Touch targets are 44px on `(pointer: coarse)`; compact sizes extend the hit area with a pseudo-element.
- Contrast: glyph 3:1 against its background in every state, in light and dark. The tone text colours measure 4.3:1 or more on `--color-base-100` and `--color-base-200`, and at least 4:1 under a row hover or selected tint. The outlined edge is 3:1.

| Key | Action |
| --- | --- |
| Tab, Shift+Tab | Move focus |
| Enter, Space | Activate (anchors: Enter only) |

## Razor

```cshtml
<ds-icon-button icon="pencil" label="Edit invoice INV-2026-0418" tone="primary" size="sm" />
<ds-icon-button icon="bell" label="Notifications" badge="3" variant="outlined" tooltip-placement="bottom" />
<ds-icon-button icon="trash" label="Delete draft" variant="tonal" tone="danger" />
<ds-icon-button icon="search" label="Search" tooltip-kbd="Ctrl K" aria-keyshortcuts="Control+K" />
<ds-icon-button icon="refresh" label="Refresh" loading="true" />
<ds-icon-button icon="share" label="Share" disabled-reason="Publish the project first" />
<ds-icon-button icon="x" label="Close" tooltip="false" />
```

The first line renders:

```html
<button class="ds-icon-button is-sm btn-primary" type="button" aria-label="Edit invoice INV-2026-0418"
        data-ds-tooltip="Edit invoice INV-2026-0418" data-ds-tooltip-named>
  <svg class="ds-icon" aria-hidden="true">…</svg>
</button>
```

| Attribute | Effect |
| --- | --- |
| `icon`, `label` | Icon name and accessible name (`aria-label`). `label` is also the tooltip text |
| `variant` | `standard` (default), `filled`, `tonal`, `outlined` |
| `tone` | `primary`, `info`, `success`, `warning`, `danger` (or `error`), `neutral`, `accent`; renders the `btn-*` class |
| `size` | `xs`, `sm`, `md` (default), `lg`, `xl` |
| `round` | Circle |
| `badge`, `badge-dot` | Count or dot; the count is added to the accessible name |
| `pressed` | `aria-pressed` |
| `tooltip` (`bool`, `true`) | DS tooltip: `data-ds-tooltip` and `data-ds-tooltip-named`, no `title`. `tooltip="false"` renders the native `title` as before 2.1 |
| `tooltip-placement` | `top` (default), `bottom`, `left`, `right`, optional `-start` or `-end` |
| `tooltip-kbd` | Shortcut shown after the tooltip text; add `aria-keyshortcuts` for a real shortcut |
| `disabled-reason` | `aria-disabled`, the reason as a hidden description and as the text of a rich tooltip under the label |
| `loading`, `disabled`, `href` | As on [button](./button.md) |

A `title` written on the element becomes the tooltip text, so two tooltips never show.

## JavaScript

Icon buttons share the [button](./button.md) API: `DS.button.loading(el, on)` and `DS.button.success(el)`. With `data-ds-toggle` the control flips `aria-pressed` and fires `ds:toggle:change`. `data-ds-copy` and `data-ds-copy-text` copy text and show the success state. The tooltip comes from `tooltip.js` (see [Tooltip](./tooltip.md)); `DS.tooltip.show(el)` opens it from code.

## Tokens

`--ds-size-target`, `--ds-size-target-compact`, `--ds-radius-md|lg|full`, `--color-base-content`, `--ds-quiet`, `--ds-primary-text`, `--ds-info-text`, `--ds-success-text`, `--ds-warning-text`, `--ds-error-text`, `--ds-focus`, `--ds-control-border`, `--color-primary`, `--ds-opacity-state-*`, `--ds-opacity-disabled`, `--ds-press-scale`, `--ds-type-micro-size|weight`.

## Native and daisyUI

`.ds-icon-button` is a `button` (or `a`) that uses the same state engine as `.btn`. It takes the daisyUI tone classes (`btn-primary`, `btn-info`, `btn-success`, `btn-warning`, `btn-error`, `btn-neutral`, `btn-accent`) but not the `.btn` style classes: on an icon button a tone class alone colours the glyph, and `is-filled` gives the solid fill. Use `is-outlined` and `is-tonal` instead of `btn-outline` and `btn-soft`. daisyUI's `btn btn-ghost btn-square` still works; the DS component adds the filled, tonal and outlined styles, round shape, badge slot, sizes and the tooltip.
