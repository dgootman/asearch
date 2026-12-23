# asearch

## Local development

Install [mise](https://mise.jdx.dev/getting-started.html), review `mise.toml`, then run these commands from the repository root.

```sh
mise trust
mise install
mise run setup
mise run dev
```

Mise installs Python, uv and Node.js. Node.js includes npm. The dev container runs the first three commands automatically. Run `mise run setup` again after pulling dependency changes. It syncs the Python virtual environment from `uv.lock` and reinstalls frontend dependencies from `package-lock.json`.

Open [localhost:8000](http://localhost:8000). The dev task builds the frontend before starting Uvicorn with Python reload. For frontend development, run `mise run watch` in a second terminal and refresh the page after changes.

Use `mise run build` for a standalone frontend build. To run a managed command without activating mise in your shell, use `mise exec -- npm --version` or `mise exec -- uv run python --version`.
