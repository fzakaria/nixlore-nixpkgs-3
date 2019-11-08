From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gitkraken: 6.3.0 -> 6.3.1
Date: Fri, 08 Nov 2019 14:17:29 +0000
Message-ID: <73048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73048
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
https://support.gitkraken.com/release-notes/current/#version-631

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @xNWDD
___
Created and pushed this branch using GitKraken 6.3.1.
Common operations seem to work fine.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/73048
base-commit: a2f62bc8fea19afa4f0788e921cfbd66e513eb59
