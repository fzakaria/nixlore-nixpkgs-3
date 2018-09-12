From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] qutebrowser: patch all python scripts
Date: Wed, 12 Sep 2018 01:59:03 +0000
Message-ID: <46556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46556
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Try to patch python scripts once and for all.
This adds all the remaining dependencies needed by qutebrowser {user,}scripts.

###### Things done
- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change
- [x] Tested compilation of all pkgs that depend on this change (mitmproxy fails but was already broken)
- [x] Tested execution of all binary files
- [x] Determined the impact on package closure size (≈1.03)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md) (new python modules need a maintainer).

---

cc: @dustinlacewell (thank you for reporting the issue)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/46556
base-commit: a25dcb66077310067ca1b59b2f38046bee752b0a
