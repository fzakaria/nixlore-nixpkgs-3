From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] Hylafaxplus
Date: Sun, 05 Aug 2018 10:18:08 +0000
Message-ID: <44496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44496
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull requests contains three commits

- add myself to the maintainers list (is that ok?)
- add a package hylafaxplus
- add a nixos module to configure the hylafax server service (including secondary tasks such as spool directory maintainance and cleanup)

###### Motivation for this change

Send and receive faxes with NixOS.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS: 18.03 & unstable
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`): NixOS 18.03
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

There is another Pull Request to that end: https://github.com/NixOS/nixpkgs/pull/19392 , involved parties: @RamKromberg , @Mic92

---
GitHub: https://github.com/NixOS/nixpkgs/pull/44496
base-commit: 3b4ab85f01673e7573f5e740fa50bbaf0174c03b
