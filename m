From: "sboosali" <sboosali@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pocketsphinx: 0.8 -> 5prealpha
Date: Wed, 28 Dec 2016 03:38:14 +0000
Message-ID: <21452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21452
X-GitHub-Login: sboosali
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Version was outdated, the old `pocketsphinx_continuous` lacked features. 

###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

(This is my first commit) `nix-shell -p nox --run "nox-review wip"` errored, but sphinxbase/pocketsphinx don't seem to have any reverse dependencies. 

cc @Fuuzetsu

---
GitHub: https://github.com/NixOS/nixpkgs/pull/21452
base-commit: c311871a6d0a3f83a0cec3e6b8804a741b83dcb5
