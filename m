From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] testssl: 2.9.5-7 -> 3.0rc5
Date: Wed, 24 Apr 2019 20:48:24 +0000
Message-ID: <60183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60183
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
These updates aren't really in sequence as the numbers would suggest, but I decided to update and clean it up a bit to latest 2.9.5-8 and then to 3.0rc4.
Changelog: https://github.com/drwetter/testssl.sh/releases/tag/v2.9.5-8
Changelog: https://github.com/drwetter/testssl.sh/releases/tag/3.0rc4

The reasoning for this is that I'm going to backport 2.9.5-8 to stable and then have unstable upgraded to 3.0rc4.

Upstream have stressed for a while that 3.0 is the new supported series but I think our stable can be fine on 2.9.5-8 for the rest of the lifetime.

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [X] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/60183
base-commit: 6186a6f012f4cc1c32cf3a6d793efa61ad9163f5
