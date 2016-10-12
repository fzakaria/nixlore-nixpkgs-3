From: "nico202" <nico202@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: julia-git miss libLLVM.so
Date: Wed, 12 Oct 2016 07:44:44 +0000
Message-ID: <19472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19472
X-GitHub-Login: nico202
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

If I add to a nix-shell environment julia-git, I can enter the environment but julia does not work.
### Steps to reproduce

Use this [nix-shell](https://gist.github.com/nico202/4aff0037f63993f871caa59bedaafe0d).
## Technical details

```
/nix/store/5izbllvwhvwawaqw23c82rbns5gd9fmg-julia-0.5.0-dev-2016-06-10/bin/julia: error while loading shared libraries: libLLVM-3.7.1.so: cannot open shared object file: No such file or directory
```
- System: 17.03pre92039.adfcc2d (Gorilla)
- Nix version: nix-env (Nix) 1.11.4
- Nixpkgs version: "17.03pre92039.adfcc2d"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/19472
