From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] wayland, weston: 1.11.0 -> 1.12.0
Date: Wed, 21 Sep 2016 12:53:37 +0000
Message-ID: <18810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18810
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

new versions
wayland: https://lists.freedesktop.org/archives/wayland-devel/2016-September/031121.html 
weston: https://lists.freedesktop.org/archives/wayland-devel/2016-September/031123.html

There were also bugfix releases on 1.11, should we backport 1.11.1 versions to 16.09?
###### Things done
- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

in addition to wayland and weston, tested compilation of wlc and sway

---
GitHub: https://github.com/NixOS/nixpkgs/pull/18810
base-commit: 30e35d12186402856c5e897c9ea3d3325655e8d4
