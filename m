From: "arcadio" <arcadio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] igv: 2.3.98 -> 2.4.6
Date: Sun, 21 Jan 2018 23:53:59 +0000
Message-ID: <34119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34119
X-GitHub-Login: arcadio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
IGV 2.4.6 is the latest stable IGV release. Branch 2.4.x brings in notable features, including CRAM and 10x support.

JRE 8 is required, but that's the default in Nixpkgs, so no changes to the derivation are needed.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

@mimadrid @Infinisil

---
GitHub: https://github.com/NixOS/nixpkgs/pull/34119
base-commit: a1e2f2a3390dcbad439e7cebc8e4fdf4e97f2b20
