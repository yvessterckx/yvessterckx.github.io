# yvessterckx.github.io

User site of https://yvessterckx.github.io/. Its home page only redirects to Diorama, a viewer for 3D models, at https://yvessterckx.github.io/diorama/.

- `index.html`: the redirect to `diorama/`.
- `diorama/`: built copy of Diorama (the Vite `dist/` output, relative base). It is the view-only build: the tools for marking and making models are only in Diorama's dev server.
- `tools/publish-diorama.sh`: builds Diorama and copies the build into `diorama/`. It never commits or pushes.

The Diorama source repository, `yvessterckx/diorama`, is private, so this repository holds a copy of the build.

The piano practice app stays at https://yvessterckx.github.io/piano/, built and deployed from the repository `yvessterckx/piano`. Before Diorama, the home page redirected there.

The earlier games portal is kept on the branch `games-portal`. To bring it back, revert the commit that replaced it on `main`.

## Update Diorama

```bash
tools/publish-diorama.sh path/to/diorama   # runs npm ci when node_modules is missing, then npm run build
git add -A && git commit -m "Publish Diorama" && git push
```
