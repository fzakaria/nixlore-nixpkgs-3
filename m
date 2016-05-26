From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Facetimehd-Firmware: Update, add update documentation, add myself as maintainer
Date: Thu, 26 May 2016 19:11:41 +0000
Message-ID: <15728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15728
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Update the firmware for facetimehd in accordance to the recent facetimehd kernel module update.

Also @womfoo requested I add myself as a maintainer, so here goes: https://github.com/NixOS/nixpkgs/pull/15708#issuecomment-221775457
###### Things done
- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"` (cheese, hangouts, skype, zoom.us, appear.in)
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [X]  Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/15728
base-commit: 6f8d2d6917ee1dc54b5bbe7a66a15e1b6bc7bec2
