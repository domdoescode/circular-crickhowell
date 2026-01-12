# Repository Guidelines

## Purpose
This repo hosts a Hugo site focused on low-impact, accessible pages. Keep output lightweight, avoid unnecessary JavaScript, and prefer semantic HTML.

## Project Structure & Module Organization
Keep source content and templates in standard Hugo locations.
- `content/` holds pages, posts, and sections (use nested folders like `content/events/`).
- `layouts/` contains templates and partials; theme overrides should mirror theme paths.
- `assets/` is for pipeline-processed assets (SCSS, JS, images referenced by Hugo Pipes).
- `static/` ships files as-is (favicons, robots.txt, downloadable PDFs).
- `data/` stores structured data used by templates (YAML/JSON/TOML).
- `i18n/` holds translation strings.
- `archetypes/` defines default front matter for new content.
- `themes/` contains vendored themes; avoid editing directly unless documenting overrides.
- `scripts/` holds maintenance scripts (e.g., theme update tooling).
- `hugo.toml` is the main configuration entry point.

## Theme Management
The theme is vendored for reproducibility.
- Current theme: `themes/hugo-bearblog`.
- Update script: `scripts/update-theme.sh` (downloads and overwrites vendor copy).
- If you override templates, place overrides in `layouts/` rather than editing `themes/` directly.

## Build, Test, and Development Commands
Hugo is the primary toolchain. There is no lint or automated test suite.
- Run dev server with drafts: `hugo server -D`
- Build site: `hugo`
- Build optimized site: `hugo --minify`
- Rebuild only drafts off: `hugo server`
- Single test: not applicable (no test framework configured)

If you introduce tests or linting in the future, document how to:
- run the full suite
- run a single test file
- run a single test case

## Content Workflow
- Homepage content lives in `content/_index.md`.
- Create new content: `hugo new <section>/<slug>.md`
- Use kebab-case slugs and filenames (`content/rides/summer-loop.md`).
- Use TOML front matter to match `hugo.toml` (`title`, `date`, `draft`).
- Prefer short, scannable headings and concise paragraphs.

## Template Guidelines
- Keep templates small and composable with partials.
- Name partials by purpose (e.g., `layouts/partials/hero.html`).
- Use semantic elements (`main`, `header`, `nav`, `footer`, `article`).
- Avoid inline scripts; prefer pure HTML/CSS.
- When overriding theme templates, mirror the upstream theme path structure.

## Styling Guidelines
- Two-space indentation in templates and data files unless a file uses a different style.
- Prefer system fonts and CSS-only dark mode (no JS toggles).
- Keep CSS minimal and avoid large background images.
- Prefer CSS variables and `prefers-color-scheme` for dark mode.

## JavaScript Policy
- Avoid JavaScript unless required for a critical feature.
- If JS is needed, keep it local, minimal, and no third-party dependencies.
- Never add analytics or tracking scripts by default.

## Naming Conventions
- Content slugs: kebab-case.
- Section names: lowercase, short, and descriptive (`posts`, `events`, `rides`).
- Template files: kebab-case where possible (`list.html`, `single.html`).
- Data files: lowercase names with clear scopes (`data/events.toml`).

## Formatting & Imports
- No import conventions apply unless you add JS/TS tooling.
- If you introduce JS/TS later, keep imports sorted alphabetically by module path.
- For SCSS, group variables, mixins, then component styles.

## Types & Error Handling
- Hugo templates rely on Go template functions; guard optional values with `with` or `default`.
- Use `isset` or `with` to avoid nil errors when reading front matter.
- Prefer `default` for missing params to keep templates resilient.

## Accessibility & Performance
- Ensure headings are hierarchical (`h1` → `h2` → `h3`).
- Provide descriptive link text.
- Keep images optimized and include `alt` text.
- Avoid auto-playing media.
- Aim for minimal requests and small page weight.

## Generated Output
- Do not commit `public/` unless a deployment workflow requires it.
- Treat `public/` as build output only.

## Security & Configuration Tips
- Keep secrets out of the repo.
- If environment variables are needed, add placeholders and document them.

## Documentation Updates
- When changing build or content workflows, update `README.md`.
- If you add tooling, update this file with new commands and conventions.

## Cursor / Copilot Rules
No `.cursor/rules/`, `.cursorrules`, or `.github/copilot-instructions.md` files are present.
If any are added later, summarize the rules here.

## Git Practices
- Keep commits small and focused.
- Use short, imperative commit messages (e.g., `Add event listing layout`).

## Review Checklist
- Content renders correctly in `hugo server -D`.
- No new external requests are introduced.
- Taxonomy pages (tags/categories) render with expected content.
- Navigation links work without JavaScript.
- Dark mode works via CSS only.
