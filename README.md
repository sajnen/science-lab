# Science Lab

Interactive physics, chemistry and maths experiments that run in the browser.
Part of Kalpaka Studio. Live at https://kalpaka-studio.github.io/science-lab/

## Demos

| Demo | Subject | Folder |
|---|---|---|
| Double-slit experiment | Physics | `site/demos/double-slit/` |
| Gravitational lensing | Physics | `site/demos/gravitational-lensing/` |
| Quantum eraser | Physics | `site/demos/quantum-eraser/` |
| Black hole up close | Physics | `site/demos/black-hole/` |
| Hydrogen atom | Chemistry | `site/demos/hydrogen-atom/` |
| Fourier epicycles | Maths | `site/demos/fourier-epicycles/` |
| Galton board | Maths | `site/demos/galton-board/` |
| Chaos: the double pendulum | Maths | `site/demos/chaos/` |

## Layout

```
site/                    everything that gets published
  index.html             home page: the catalogue of demos
  demos.js               the catalogue list (title, subject, summary)
  shared/lab.css         shared colours, fonts and controls (light and dark mode)
  demos/<slug>/index.html  one self-contained page per demo
scripts/deploy-web.ps1   copies site/ into ../kalpaka-studio-site/science-lab and pushes
```

Pages are plain HTML, CSS and JavaScript with no build step and no external
libraries, so they work offline and from `file://`.

## Fourier drawing files

The Fourier epicycles demo can save a drawing as `fourier-drawing.json` or as a share
link (`.../fourier-epicycles/#d=...`). Both hold only the circles:

```json
{
  "type": "kalpaka-fourier-drawing", "version": 1,
  "circlesInUse": 80,
  "visible": [[0, 0.28], [0.457, 0.66]],
  "circles": [[1, 120.5, -33.2], [-1, 40.1, 12.7]]
}
```

Each circle is `[k, x, y]`: it turns `k` times per loop and its arm starts at `(x, y)` pixels,
so the picture is the sum of `(x + iy)·e^(2πikt)` for t from 0 to 1. `visible` lists the parts
of the loop that are real strokes; the rest is drawn see-through. Links use a compact 16-bit
binary form of the same data (version 2 in `pack()` / `unpack()`).

## Add a new demo

1. Create `site/demos/<slug>/index.html`. Copying the double-slit page is the
   quickest start: keep the `<link rel="stylesheet" href="../../shared/lab.css">`
   line and the breadcrumb back to `../../`.
2. Add an entry to `site/demos.js` with the same `slug`, a title, subject
   (Physics, Chemistry, Maths, ...) and a one-line summary. Subject filter
   buttons appear on the home page once there are two or more subjects.
3. Add a row to the table above.
4. Open `site/index.html` in a browser to check it, then commit.

## Publish

The studio site repo (`Kalpaka-Studio/kalpaka-studio.github.io`) must be checked
out next to this folder as `kalpaka-studio-site`.

```powershell
powershell -ExecutionPolicy Bypass -File scripts\deploy-web.ps1
```

Use `-Target test` to publish to `/science-lab-test/` first.
