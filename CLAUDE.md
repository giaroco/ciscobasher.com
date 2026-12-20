# ciscobasher.com

Static website, published from `site/` to Azure Storage (`$web`) by `scripts/publish.sh`, which `.github/workflows/publish.yml` runs on push to `main`. Upload-only: the container also holds other projects' folders (such as `observatoryrc/`), which this repo leaves alone.

- **Design**: read `docs/DESIGN.md` before creating or restyling any page; it holds the colour tokens, layout and components.
- **Vocabulary**: `GLOSSARY.md` defines Product, Privacy Declaration, Website Privacy Declaration and Home Page.
- **Products**: a Product change touches `site/index.html`, `site/llms.txt`, and `site/sitemap.xml` for new pages; icons in `site/products/` are copies from the product repos.
