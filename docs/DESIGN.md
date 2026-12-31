# Ciscobasher design spec

How the ciscobasher.com pages look and how they are built, so a new page, or another project's page, can match them closely. The canonical CSS lives in `site/index.html`, `site/privacy/index.html` and `site/error.html`; when you change a value there, change it here too.

## Principles

- **Night sky.** Dark only: near-black blue background, a soft blue glow at the top, faint stars. There is no light theme and no `prefers-color-scheme` switch.
- **Red accent, used sparingly.** Red keeps an observer's night vision, so `--accent` marks only what matters: links, the main button, badges, the brand mark, a few rules. Large areas stay blue-black.
- **Self-contained pages.** Each page is one HTML file with an inline `<style>`. Fonts are the system stack, icons are local files or inline SVG, and pages load nothing from other websites and run no scripts. The Website Privacy Policy promises this, so a page that breaks it also breaks that promise.

## Colour tokens

Every page starts its `<style>` with this exact block and uses only these variables in its rules:

```css
:root{
  --bg:#07090f;--bg2:#0d1120;--card:#121729;--line:#232a44;--glow:#1b2450;
  --text:#e6e8f0;--text-soft:#cdd1df;--muted:#9aa1b8;
  --accent:#ff6b5b;--accent-soft:#ff6b5b22;--accent-line:#ff6b5b55;--on-accent:#1a0705;
}
```

| Token | Value | Role |
|---|---|---|
| `--bg` | `#07090f` | Page background (also set on `html`, so overscroll stays dark) |
| `--bg2` | `#0d1120` | Recessed surfaces: tags, the hero pill (at 60 % opacity) |
| `--card` | `#121729` | Raised surfaces: product cards |
| `--line` | `#232a44` | Every border and divider; ring around product icons |
| `--glow` | `#1b2450` | Blue radial glow at the top of each page |
| `--text` | `#e6e8f0` | Headings, brand name, primary text |
| `--text-soft` | `#cdd1df` | Body paragraphs (card descriptions, privacy text) |
| `--muted` | `#9aa1b8` | Secondary text: subtitles, nav, tags, footer, dates |
| `--accent` | `#ff6b5b` | Links, primary button, focus ring, badges, brand mark |
| `--accent-soft` | `#ff6b5b22` | Badge fill |
| `--accent-line` | `#ff6b5b55` | Badge border |
| `--on-accent` | `#1a0705` | Text on an `--accent` fill (buttons) |

Exceptions: the star dots are white with alpha (`#fff5`–`#fffa`), and inline SVG attributes use the hex values, because SVG attributes cannot read CSS variables.

## Typography

- Font stack: `system-ui,-apple-system,"Segoe UI",Roboto,sans-serif`. No web fonts.
- Body line height: `1.55` on wide pages, `1.6` on text pages.
- Sizes:

| Element | Size | Weight / extras |
|---|---|---|
| Hero `h1` | `clamp(2rem,5vw,3.25rem)` | line-height `1.15`, `max-width:18ch` |
| Text-page `h1` | `clamp(1.8rem,4vw,2.4rem)` | line-height `1.2` |
| Section `h2` | `1.5rem` | margin-bottom `1.5rem` |
| Text-page `h2` | `1.15rem` | margin `2rem 0 .5rem` |
| Card `h3` | `1.2rem` | |
| Hero paragraph | `1.15rem` | `--muted`, `max-width:44rem` |
| Brand name | `1.1rem` | `700`, letter-spacing `.02em` |
| Kind label | `.8rem` | uppercase, letter-spacing `.08em`, `--muted` |
| Small print (tags, badges, dates) | `.72rem`–`.85rem` | |

## Layout

- Wrapper `.wrap{max-width:62rem;margin:0 auto;padding:0 1.25rem}` on wide pages; `max-width:42rem` on text pages (privacy). The 404 page has no wrapper: its content is centred in the viewport with `display:grid;place-items:center;min-height:100vh`.
- Vertical rhythm: header `1.25rem 0`; hero `5rem 0 4rem`; sections `2.5rem 0`; footer `margin-top:3rem;padding:2rem 0 3rem`.
- Grids collapse without media queries: `grid-template-columns:repeat(auto-fit,minmax(17rem,1fr));gap:1.25rem` for cards and `minmax(15rem,1fr)` for the "How we build" columns. Rows wrap with `flex-wrap:wrap`. No breakpoints are defined.
- Radii: cards and product icons `14px`, buttons `8px`, tags `6px`, pills and badges `999px`.
- `*{box-sizing:border-box}`.

## Background

Wide pages layer eight star dots over the glow:

```css
body{background:
    radial-gradient(1px 1px at 12% 18%,#fff9 50%,transparent 51%),
    radial-gradient(1px 1px at 27% 62%,#fff6 50%,transparent 51%),
    radial-gradient(1.5px 1.5px at 41% 9%,#fffa 50%,transparent 51%),
    radial-gradient(1px 1px at 58% 33%,#fff7 50%,transparent 51%),
    radial-gradient(1px 1px at 73% 14%,#fff8 50%,transparent 51%),
    radial-gradient(1.5px 1.5px at 86% 44%,#fff9 50%,transparent 51%),
    radial-gradient(1px 1px at 93% 8%,#fff6 50%,transparent 51%),
    radial-gradient(1px 1px at 6% 41%,#fff5 50%,transparent 51%),
    radial-gradient(ellipse at 70% -10%,var(--glow) 0%,transparent 60%),
    var(--bg);
  background-repeat:no-repeat;
  background-size:100% 32rem,100% 32rem,100% 32rem,100% 32rem,100% 32rem,100% 32rem,100% 32rem,100% 32rem,100% 40rem,auto}
```

Text pages use only the glow (`ellipse at 70% -10%`, `transparent 55%`); the 404 page centres it (`ellipse at 50% -10%`, `transparent 60%`).

## Brand mark

A ringed dot with two stars, used at 28 px beside the bold name "Ciscobasher" in the header, linking to `/`:

```html
<a class="brand" href="/" aria-label="Ciscobasher home">
  <svg viewBox="0 0 32 32" aria-hidden="true"><circle cx="16" cy="16" r="14" fill="none" stroke="#ff6b5b" stroke-width="2"/><circle cx="16" cy="16" r="3" fill="#ff6b5b"/><circle cx="24" cy="9" r="1.5" fill="#e6e8f0"/><circle cx="8" cy="22" r="1" fill="#e6e8f0"/></svg>
  Ciscobasher
</a>
```

`.brand{display:flex;align-items:center;gap:.6rem;font-weight:700;letter-spacing:.02em;color:var(--text);text-decoration:none;font-size:1.1rem}`, `.brand svg{width:28px;height:28px}`.

The favicon (`site/favicon.svg`) is the same mark on a `#07090f` rounded square (`rx="7"`), ring radius 11, one star.

## Components

### Header
`header.top{display:flex;flex-wrap:wrap;align-items:center;justify-content:space-between;gap:.5rem 1.25rem;padding:1.25rem 0}`: brand on the left, nav on the right; on a phone the nav wraps below the brand. `header.top nav{display:flex;flex-wrap:wrap;gap:.25rem 1.25rem}`. Nav links: `--muted`, no underline, `.95rem`, `white-space:nowrap`, `--text` on hover.

### Hero
`h1`, one `--muted` paragraph, then a status pill:
`.note{margin-top:1.5rem;font-size:.95rem;display:inline-flex;align-items:center;gap:.5rem;padding:.4rem .8rem;border:1px solid var(--line);border-radius:999px;background:color-mix(in srgb,var(--bg2) 60%,transparent)}` holding a glowing dot `.dot{width:.55rem;height:.55rem;border-radius:50%;background:var(--accent);box-shadow:0 0 8px var(--accent)}`.

### Product card
```html
<article class="card">
  <div class="card-head">
    <img src="/products/NAME.svg" alt="" width="64" height="64">
    <div>
      <h3>Name <span class="badge">Free</span></h3>
      <p class="kind">Stream Deck plugin</p>
    </div>
  </div>
  <p class="desc">One or two sentences.</p>
  <ul class="tags"><li>macOS</li><li>Windows</li></ul>
  <div class="links"><a class="btn" href="…">Get it on …</a><a href="…">Privacy policy</a></div>
</article>
```
```css
.card{background:var(--card);border:1px solid var(--line);border-radius:14px;padding:1.5rem;display:flex;flex-direction:column}
.card h3{margin:0 0 .35rem;font-size:1.2rem;display:flex;align-items:center;gap:.6rem;flex-wrap:wrap}
.kind{font-size:.8rem;color:var(--muted);text-transform:uppercase;letter-spacing:.08em;margin:0}
.card-head{display:flex;align-items:flex-start;gap:1rem;margin:0 0 1rem}
.card-head img{width:64px;height:64px;border-radius:14px;flex:none;box-shadow:0 0 0 1px var(--line)}
.card p.desc{margin:0 0 1rem;color:var(--text-soft)}
.links{margin-top:auto;display:flex;flex-wrap:wrap;gap:.75rem 1.25rem;align-items:center;font-size:.95rem}
```
The icon is top-aligned so it stays put when a long name or badge wraps. `.links` uses `margin-top:auto`, which keeps the buttons of neighbouring cards on one line. Product icons are dark-blue squares; the 1px `--line` ring separates them from the card.

### 3D Model card
A full-width `.card.model` for each 3D Model, stacked in `.models`: one large lead picture beside the text, then the other pictures as a thumbnail row. Every picture links to its own full-size file, so no script is needed. The section's `.intro` line says that the pictures are renders.
```html
<article class="card model">
  <div class="model-main">
    <a href="/models/NAME/LEAD.webp"><img src="/models/NAME/LEAD.webp" alt="What it shows" width="1600" height="1067" loading="lazy"></a>
    <div>
      <h3>Name</h3>
      <p class="kind">3D-printable mount</p>
      <p class="desc">One or two sentences.</p>
      <ul class="tags"><li>Fits this equipment</li></ul>
    </div>
  </div>
  <div class="thumbs"><!-- same <a><img></a> for each other picture --></div>
  <details class="parts">
    <summary>Parts list</summary>
    <table>
      <thead><tr><th scope="col">Qty</th><th scope="col">Part</th></tr></thead>
      <tbody><tr><th colspan="2" scope="rowgroup">Printed</th></tr><tr><td>1</td><td>Plate</td></tr></tbody>
      <tbody><tr><th colspan="2" scope="rowgroup">Hardware</th></tr><tr><td>4</td><td>M5 nut</td></tr></tbody>
    </table>
    <p>What the list leaves out.</p>
  </details>
</article>
```
```css
.intro{color:var(--muted);margin:-1rem 0 1.5rem}
.models{display:grid;gap:1.25rem}
.model{gap:1.25rem}
.model-main{display:grid;grid-template-columns:repeat(auto-fit,minmax(min(17rem,100%),1fr));gap:1.25rem 1.5rem;align-items:center}
.model .kind{margin-bottom:1rem}
.model .tags{margin-bottom:0}
.model img{display:block;width:100%;height:auto;border-radius:8px;box-shadow:0 0 0 1px var(--line)}
.thumbs{display:grid;grid-template-columns:repeat(auto-fit,minmax(8rem,1fr));gap:.75rem}
.parts summary{cursor:pointer;color:var(--accent);width:fit-content}
.parts summary:focus-visible{outline:2px solid var(--accent);outline-offset:3px;border-radius:4px}
.parts table{border-collapse:collapse;width:100%;max-width:32rem;margin-top:.75rem;font-size:.95rem;color:var(--text-soft)}
.parts th,.parts td{text-align:left;padding:.35rem .75rem .35rem 0;border-bottom:1px solid var(--line)}
.parts th{font-size:.8rem;font-weight:600;color:var(--muted)}
.parts tr>:first-child:not([colspan]){width:3.5rem}
.parts p{margin:.75rem 0 0;font-size:.85rem;color:var(--muted)}
```
Pictures are 1600 × 1067 WebP files in `site/models/NAME/`. A transparent background is fine: the card shows through. The lead picture shows the part in use. The Parts List is a native `<details>`, closed by default, so it needs no script.

### Tag, badge, button
```css
.tags{display:flex;flex-wrap:wrap;gap:.4rem;margin:0 0 1.25rem;padding:0;list-style:none}
.tags li{font-size:.8rem;padding:.15rem .55rem;border-radius:6px;background:var(--bg2);border:1px solid var(--line);color:var(--muted)}
.badge{font-size:.72rem;font-weight:600;padding:.15rem .5rem;border-radius:999px;background:var(--accent-soft);color:var(--accent);border:1px solid var(--accent-line)}
.btn{display:inline-block;padding:.5rem .95rem;border-radius:8px;background:var(--accent);color:var(--on-accent);font-weight:600;text-decoration:none}
.btn:hover{filter:brightness(1.1)}
```
Tags are facts (platforms, requirements), and badges are status ("Free", "Coming soon"). Each card has at most one `.btn`; secondary actions are plain links, and a missing action is a `--muted` sentence ("Coming soon to …").

### "How we build" columns
`.about div{border-left:2px solid var(--accent);padding-left:1rem}`: `h3` at `1.05rem`, paragraph in `--muted`.

### Footer
`footer{border-top:1px solid var(--line);margin-top:3rem;padding:2rem 0 3rem;color:var(--muted);font-size:.9rem;display:flex;justify-content:space-between;flex-wrap:wrap;gap:1rem}`: copyright, "No cookies, no tracking · Privacy" (linking to `/privacy/`), contact email.

### Links and focus
`a{color:var(--accent)}` with the default underline; `a:focus-visible{outline:2px solid var(--accent);outline-offset:3px;border-radius:4px}`.

## Page templates

- **Home page**: header, hero, `#products` section with the card grid, `#models` section with the 3D Model cards, "How we build" section, footer.
- **Text page** (privacy policies, Guides, legal text): narrow `42rem` wrapper, brand-only header, `h1` with a `.lead` paragraph (`1.1rem`, `--text-soft`), `h2` sections, `p,li` in `--text-soft`, `ul,ol` indented `1.2rem`, `.updated` date (`.85rem`, `--muted`, `margin-top:2.5rem`), footer with "Back to Ciscobasher".
- **404 page**: centred stack: `404` in `--accent` (`.85rem`, letter-spacing `.2em`), `h1` "Lost in the dark", `--muted` sentence, `.btn`-style link home, small `--muted` underlined "Privacy" link.

## Checking a page

Serve `site/` locally (`python3 -m http.server`) and take a headless screenshot (`firefox --headless --screenshot`; snap Firefox can only write into `$HOME`). Compare it against the existing pages: same background, same token colours, red used only on accents.
