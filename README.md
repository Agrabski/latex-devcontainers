# latex-devcontainers

LaTeX images for devcontainers, built by GitHub Actions on TeX Live's basic scheme.

| Image | For |
|---|---|
| `ghcr.io/agrabski/latex-devcontainers:paper` | articles and journal or conference papers |
| `ghcr.io/agrabski/latex-devcontainers:beamer` | everything in `paper`, plus slides, exercises and handbooks |

Use one in `.devcontainer.json`:

```json
{ "image": "ghcr.io/agrabski/latex-devcontainers:paper" }
```

## Adding a package

TeX packages are whitelisted in `packages/paper.txt` and `packages/beamer.txt`.
When a build reports `File 'x.sty' not found`, find its package with `tlmgr search --global --file /x.sty`,
add it to a list and push.

Each build also has a tag with its commit, such as `paper-<sha>`.
Use that tag to rebuild an old document with the same TeX Live.
