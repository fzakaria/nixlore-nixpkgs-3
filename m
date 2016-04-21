From: "dancek" <dancek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ag: init at 0.31.0
Date: Thu, 21 Apr 2016 13:17:36 +0000
Message-ID: <14868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14868
X-GitHub-Login: dancek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done
- [ ] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

I'm used to `ack`/`ag` for searching in code, as they're easier to use than `grep`. NixOS currently has neither, so here's `ag` (which is faster of the two).

I couldn't figure out how to `nix-build --option build-use-chroot true` after already building once [the way described in the manual](https://nixos.org/nixpkgs/manual/#chap-quick-start), so unfortunately I didn't test that.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14868
base-commit: a74aa5bce790b4c334eee51213aba99bb9c03251
