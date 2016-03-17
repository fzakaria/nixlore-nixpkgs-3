From: "namore" <namore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rake: init at 11.1.1
Date: Thu, 17 Mar 2016 18:17:05 +0000
Message-ID: <13998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13998
X-GitHub-Login: namore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add package "rake", which is a ruby-based build tool.
Obviously, no other packages depend on rake, so the addition should not break anything.
###### Things done:
- [ ] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- Built on platform(s)
  - [X] NixOS
  - [ ] OS X
  - [ ] Linux
- [X] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"` (... no dependencies)
- [X] Tested execution of all binary files (usually in `./result/bin/`) (... no binary files)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13998
base-commit: d8a1eaa142c2573753fc69361ec8ae267b47bff5
