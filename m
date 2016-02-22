From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] ocamlPackages: add tsdl and result
Date: Mon, 22 Feb 2016 20:10:23 +0000
Message-ID: <13378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13378
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done:
- [X] Tested via `nix.useChroot`.
- [X] Built on platform(s): Linux x86-64.
- [X] Tested compilation of all pkgs that depend on this change.
- [X] Tested execution of binary products.
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
###### Extra

Adds 2 new OCaml packages: `tsdl` (SDL2 bindings) and `result` (compatibility module)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13378
base-commit: cd897f657c28fafe9b018feb25ef5f2dbf691e48
