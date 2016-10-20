From: "goetzst" <goetzst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] eclipse: cleanup (#19723)
Date: Thu, 20 Oct 2016 18:07:48 +0000
Message-ID: <19728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19728
X-GitHub-Login: goetzst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

attempt to clean up the mess that is the eclipse management file
Idea:
- sorted packages alpahbetically
- sorted package version (newest first) (makes it easier to add new version)
- added an overview over available eclipse packages
###### Things done
- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [ ] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/19728
base-commit: 087cab0592091019b14a5974d8f3a3c8e85f78e1
