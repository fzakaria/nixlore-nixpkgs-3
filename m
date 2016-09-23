From: "winksaville" <winksaville@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Update broken link in CONTRIBUTING.md
Date: Fri, 23 Sep 2016 23:48:17 +0000
Message-ID: <18902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18902
X-GitHub-Login: winksaville
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Fix #18901 
###### Things done

Changed the file and clicked on the link, it no longer is broken.
- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [ ] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

The current link returns a 404 error

---
GitHub: https://github.com/NixOS/nixpkgs/pull/18902
base-commit: 468b2d9c00dd05a4f16135cc8da1d67882b91f7f
