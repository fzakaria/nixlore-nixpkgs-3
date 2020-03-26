From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] python3Packages.xdg: init at 4.0.1
Date: Thu, 26 Mar 2020 00:07:59 +0000
Message-ID: <83389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83389
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
one of the scripts at work required this.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
```
[1 built, 0.0 MiB DL]
https://github.com/NixOS/nixpkgs/pull/83389
21 package marked as broken and skipped:
octave-jit octoprint php72Packages-unit.php_excel php72Packages.php_excel php73Packages-unit.php_excel php73Packages.php_excel php74Packages-unit.couchbase php74Packages-unit.pcs php74Packages-unit.php_excel php74Packages.couchbase php74Packages.php_excel python27Packages.habanero python27Packages.handout python27Packages.hass-nabucasa python37Packages.notify python37Packages.pasteScript python37Packages.pyblock python38Packages.notify python38Packages.pasteScript python38Packages.pyblock qes

16 package built:
python27Packages.cleo python27Packages.clikit python27Packages.pastel python27Packages.poetry python37Packages.aria2p python37Packages.cleo python37Packages.clikit python37Packages.pastel python37Packages.poetry python37Packages.xdg python38Packages.aria2p python38Packages.cleo python38Packages.clikit python38Packages.pastel python38Packages.poetry python38Packages.xdg
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/83389
base-commit: a15e0daf9918f4f29794652655e13e31cd3b79da
