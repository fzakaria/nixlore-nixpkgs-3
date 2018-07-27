From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] chromium: 67.0.3396.87 -> 68.0.3440.75 (18.03 backport)
Date: Fri, 27 Jul 2018 19:51:36 +0000
Message-ID: <44163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44163
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

New major version is out, so we need to backport all changes to 18.03 to get it there. This PR includes PR https://github.com/NixOS/nixpkgs/pull/43539 and PR https://github.com/NixOS/nixpkgs/pull/44132 cherry-picked to release-18.03 branch.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

I've checked only stable branch because of reasons in PR https://github.com/NixOS/nixpkgs/pull/44132

---

CC @bendlas @7c6f434c

---
GitHub: https://github.com/NixOS/nixpkgs/pull/44163
base-commit: 95aa869f04c131d2b488ee36be721bf8af28c1a9
