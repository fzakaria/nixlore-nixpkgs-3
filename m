From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] deepin.dde-daemon: 3.27.2.5 -> 3.27.2.6; fix some hard coded paths
Date: Wed, 26 Jun 2019 02:12:47 +0000
Message-ID: <63796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63796
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

- deepin.dde-daemon: 3.27.2.5 -> 3.27.2.6
- deepin.dde-daemon: fix some hard coded paths

About packaging deepin for NixOS: https://github.com/NixOS/nixpkgs/issues/59023

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/63796
base-commit: 648ca9b5f37c1d9c618e55a7f049e7ea982a790f
