From: "baldo" <baldo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] wineStaging, wineUnstable: 2.13 -> 2.14
Date: Sun, 13 Aug 2017 20:53:48 +0000
Message-ID: <28245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28245
X-GitHub-Login: baldo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

###### Things done

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Behavior playing games is as expected so far. winecfg and notepad run fine. I haven't run every executable for unstable and staging though.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/28245
base-commit: 651236d4efda5f04763c878b1a95c8a2a3c322e3
