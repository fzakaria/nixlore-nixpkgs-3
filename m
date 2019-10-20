From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pythonPackages.pybids: 0.9.2 -> 0.9.4
Date: Sun, 20 Oct 2019 17:15:39 +0000
Message-ID: <71458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71458
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
just updating packages I maintain

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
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

python38Packages.pytest is broken on master
```
[4 built (5 failed), 46 copied (38.8 MiB), 12.1 MiB DL]
error: build of '/nix/store/nsn40kch3b3scmbscyfzi8nz9wz8vgvl-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/71458
2 package failed to build:
python38Packages.nipype python38Packages.pybids

4 package were build:
python27Packages.nipype python27Packages.pybids python37Packages.nipype python37Packages.pybids
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/71458
base-commit: f35f0880f2cdbc8c1bc81492811251f120d7a9bc
