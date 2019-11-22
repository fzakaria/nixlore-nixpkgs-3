From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.spglib: 1.12.1.post0 -> 1.14.1.post0
Date: Fri, 22 Nov 2019 03:22:18 +0000
Message-ID: <73899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73899
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
fix seekpath build

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @
```
[13 built, 17 copied (171.3 MiB), 70.0 MiB DL]
https://github.com/NixOS/nixpkgs/pull/73899
13 package were built:
python27Packages.seekpath python27Packages.spglib python37Packages.boltztrap2 python37Packages.dftfit python37Packages.lammps-cython python37Packages.pymatgen python37Packages.pymatgen-lammps python37Packages.seekpath python37Packages.spglib python37Packages.sumo python38Packages.boltztrap2 python38Packages.seekpath python38Packages.spglib
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/73899
base-commit: 31a9f6a341b4088731c4e83758ca8901290e489e
