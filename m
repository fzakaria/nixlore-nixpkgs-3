From: "tadeokondrak" <tadeokondrak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] vapoursynth: restructure and add plugins
Date: Tue, 14 May 2019 23:19:54 +0000
Message-ID: <61524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61524
X-GitHub-Login: tadeokondrak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

depends on #58859

###### Motivation for this change

Better structure for adding future plugins

###### Things done

### Restructure
No build changes, only package names and directories.
- `vapoursynth-mvtools` -> `vapoursynth.plugins.mvtools` or `vapoursynthPlugins.mvtools`

### New plugins
- [x] `ffms2`
  - [x] built
  - [x] tested
- [x] `autocrop`
  - [x] built
  - [ ] tested
- [x] `beziercurve`
  - [x] built
  - [ ] tested

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/61524
base-commit: 5ff79afb2bfa4c73f5957f91d578d9ed6bc09282
