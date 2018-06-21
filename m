From: "bkchr" <bkchr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] tests.plasma5: Fixes OCR in sddm by providing a custom theme
Date: Thu, 21 Jun 2018 12:54:28 +0000
Message-ID: <42327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42327
X-GitHub-Login: bkchr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The custom theme just sets the old background colour that OCR works
again.

###### Motivation for this change
Fixes: https://github.com/NixOS/nixpkgs/issues/42315

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/42327
base-commit: 599e3aa7a0bb95028cd916f63a6ff585c0320efd
