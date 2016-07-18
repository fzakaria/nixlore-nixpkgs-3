From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] youtube-dl: 2016.07.09.2 -> 2016.07.17
Date: Mon, 18 Jul 2016 16:58:09 +0000
Message-ID: <17070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17070
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi -- my first NixOS PR. :wave:
#### Motivation for this change

youtube-dl stopped working. This new version seems to fix it.
#### Things done
- [ ] Tested using sandboxing (nix.useChroot on NixOS, or option build-use-chroot in nix.conf on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in ./result/bin/)
- [x] Fits CONTRIBUTING.md

---
GitHub: https://github.com/NixOS/nixpkgs/pull/17070
base-commit: 6f893694401fa3048eed94c865ed3f0038deac44
