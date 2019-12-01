From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] azure-cli: 2.0.76 -> 2.0.77
Date: Sun, 01 Dec 2019 22:30:18 +0000
Message-ID: <74807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74807
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
new bump

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @
```
azure-cli python27Packages.azure-loganalytics python27Packages.azure-mgmt-compute python37Packages.azure-loganalytics python37Packages.azure-mgmt-appconfiguration python37Packages.azure-mgmt-compute python37Packages.azure-mgmt-monitor python38Packages.azure-loganalytics python38Packages.azure-mgmt-appconfiguration python38Packages.azure-mgmt-compute python38Packages.azure-mgmt-monitor
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/74807
base-commit: bb1013511e1e5edcf314df8321acf2f3c536df0d
