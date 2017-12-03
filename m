From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/9] Make less known wayland compositors usable
Date: Sun, 03 Dec 2017 20:37:53 +0000
Message-ID: <32285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32285
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

They are currently either broken or not usable out of box. This PR fixes that.

way-cooler:
- [x] update to fix build https://github.com/NixOS/nixpkgs/pull/30088
- [x] fix crash
- [x] locker by alt+shift+l

via module
- [x] wc-grab and way-cooler-bg extensions
- [x] terminal by alt+enter
- [x] menu by alt+d
- [x] optional bar

orbment:
- [x] terminal by win+enter
- [x] menu by win+p

velox:
- [x] update to make it work
must be launched via swc-launch https://github.com/michaelforney/velox/issues/25
- [x] terminal by win+shift+enter
- [x] menu by win+r

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/32285
base-commit: 95bb687b38e5f5607c5acac588239489874278ae
