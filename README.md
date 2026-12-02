# Siorb

The best game about yerba mate ever: https://siorb.dobreziele.pl

A static snapshot of the former Rails app (the Rails code is in git history). Everything
served lives in `public/`:

- `index.html` - the page: the game and the frozen list of player comments
- `mobile.html` - served instead of `index.html` to phones (the game needs a keyboard)
- `assets/` - the precompiled game bundle (`application.js`, `application.css`), its
  images, sounds and fonts, as the Rails asset pipeline last built them (only patched
  to use relative paths)

All paths are relative, so the page works from any host or straight from disk: open
`public/index.html`, or run `python3 -m http.server -d public` and visit
http://localhost:8000. `window.gon` must exist before the bundle loads. Scores are no
longer saved: on the server the game's `/api/` calls get an empty 204 from nginx.
