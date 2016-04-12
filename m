From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Kdevelop5 beta 2
Date: Tue, 12 Apr 2016 21:17:29 +0000
Message-ID: <14638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14638
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested this on 16.03 - starts up all right, sometimes freezes but that seems like an upstream bug. I assume it works all right within Plasma5 but since I'm using it from Xfce, I had to do some system configuration (like in the kde5 desktop-manager service) to get KDE5 apps to run in general, and also [this hack](https://github.com/NixOS/nixpkgs/issues/13715#issuecomment-209089191) to get icons to show up.
###### Things done
- [x] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14638
base-commit: 39ebb01d6e8d19b042fe65d303234d0db27877eb
