From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pixiecore: init at 2020-03-25
Date: Wed, 25 Mar 2020 19:58:01 +0000
Message-ID: <83373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83373
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This is a rebase of #62113 (without the module, I'll do that next). I added the other contributor as a `Co-authored-by`.

package and module requested in #49740

Note that according to https://github.com/danderson/netboot the project is "no longer actively developed". But it still works fine and it's a really useful tool. See https://nixos.wiki/wiki/Netboot

@Lassulus @aanderse @Ekleog

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/83373
base-commit: 33f0805fe086ab309f9d3bebc31522fc13881825
