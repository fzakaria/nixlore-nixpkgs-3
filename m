From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] python38Packages.azure-mgmt-cosmosdb: 0.8.0 -> 0.9.0
Date: Fri, 29 Nov 2019 21:45:12 +0000
Message-ID: <74687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74687
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
freeze the version used in azure-cli, so it doesn't break

closes #74574

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @
```
[3 built, 0.0 MiB DL]
https://github.com/NixOS/nixpkgs/pull/74687
4 package were built:
azure-cli python27Packages.azure-mgmt-cosmosdb python37Packages.azure-mgmt-cosmosdb python38Packages.azure-mgmt-cosmosdb
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/74687
base-commit: d019acd54101ee2efc0b406032b0ede316e29dbd
