From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mutt: 1.6.0 -> 1.6.2
Date: Sat, 09 Jul 2016 03:20:34 +0000
Message-ID: <16805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16805
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

See #16772
###### Things done
- [x] Tested using sandboxing
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

I have taken the patches from the [mutt-sidebar](https://aur.archlinux.org/cgit/aur.git/tree/?h=mutt-sidebar) AUR package. I have tried both sidebar and trash folder: they seem to work however I'm not personally using these features and I have not configured them so I can't be 100% sure.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/16805
base-commit: 599cf0fe504c6d46457f558468152994576661a7
