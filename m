From: "bkase" <bkase@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vim-plugins: add airline-themes
Date: Sun, 20 Mar 2016 09:36:18 +0000
Message-ID: <14072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14072
X-GitHub-Login: bkase
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[vim-airline](https://github.com/vim-airline/vim-airline) now requires themes to live in [vim-airline-themes](https://github.com/vim-airline/vim-airline-themes).

This is my first PR here, let me know if I'm doing anything wrong.
###### Things done:
- [ ] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

cc @jagajaga

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14072
base-commit: f1351254adfc50861cff4efafed47cf8ef8938bc
