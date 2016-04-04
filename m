From: "kragniz" <kragniz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] mutt: 1.5.24 -> 1.6.0
Date: Mon, 04 Apr 2016 23:06:17 +0000
Message-ID: <14459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14459
X-GitHub-Login: kragniz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done:
- [ ] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

Release notes: http://www.mutt.org/changes.html

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14459
base-commit: 95afec55a2cdecec937d13bde49b9fe11ce02929
