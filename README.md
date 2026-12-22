# ciscobasher.com

The source of [ciscobasher.com](https://ciscobasher.com), the website of Ciscobasher, which makes software for amateur astronomers.

## Layout

- `site/`: the website itself, served as is. Plain HTML pages with inline CSS, no build step and no scripts.
- `scripts/publish.sh`: uploads `site/` to the Azure Storage static website container (`$web`).
- `.github/workflows/publish.yml`: runs the publish script on GitHub Actions.
- `docs/DESIGN.md`: the design spec.
- `GLOSSARY.md`: the words this project uses.

## Preview locally

```sh
python3 -m http.server -d site
```

Then open http://localhost:8000.

## Publishing

A push to `main` that changes `site/**`, `scripts/publish.sh` or the workflow publishes the site. You can also run the **Publish website** workflow by hand. It needs the repository secret `AZURE_SAS_URL`, a SAS URL for the storage account or the `$web` container with write and list permission.

To publish from your own machine:

```sh
AZURE_SAS_URL='https://<account>.blob.core.windows.net/?<sas>' bash scripts/publish.sh
```

The script only uploads. It never deletes, for two reasons:

- A file you remove from `site/` stays live until you delete it from the `$web` container yourself, for example in the Azure portal.
- The container also holds folders that other projects publish, such as `observatoryrc/`. This repo leaves them alone.

## Adding or changing a Product

1. Update the Product's card on the Home Page in `site/index.html`, along with the page description and the hero text if they name the Products.
2. Update `site/llms.txt`.
3. Add any new page to `site/sitemap.xml`, and update `lastmod` for pages that change.
4. Copy the Product's icon from its own repo into `site/products/`, and copy it again when it changes.

## Further reading

- [`docs/DESIGN.md`](docs/DESIGN.md): colour tokens, layout and components. Read it before you create or restyle a page.
- [`GLOSSARY.md`](GLOSSARY.md): what Product, Privacy Policy, Website Privacy Policy, Home Page, Guide and Alpaca Server mean here.
