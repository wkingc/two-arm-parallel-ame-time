# Overview

This is the code used to create the tutorial at <a href="https://www.kingcopeland.com/two-arm-parallel-ame-time/" target="_blank">https://www.kingcopeland.com/two-arm-parallel-ame-time/</a>.

## Dev container

With Docker running and the Dev Containers extension installed in VS Code,
open this folder and run **Dev Containers: Reopen in Container** from the
Command Palette. The first build installs R 4.6.2, Quarto, and the packages
in `renv.lock`. Rebuild the container after changing the lockfile.

- **Codex** — Open the Codex sidebar or run `codex` in the terminal and sign in when prompted.
- **HTML preview** — Open `index.html` or another HTML file and run **Live Preview: Show Preview (Internal Browser)** from the Command Palette.
- **Render** — Run `sh render.sh` in the container terminal to regenerate `index.html`.
