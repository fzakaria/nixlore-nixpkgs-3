From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pythonPackages.paramiko: 2.4.2 -> 2.6.0
Date: Sat, 03 Aug 2019 02:07:17 +0000
Message-ID: <65827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65827
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
noticed it was out of date.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @aszlig

failed packages were because i couldn't d/l from oracle
```
[53 built (3 failed), 563 copied (961.1 MiB), 141.4 MiB DL]
error: build of '/nix/store/fy798da7an4p8k3gvq411lqqv5nr3cz0-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/65827
1 package failed to build:
python37Packages.patator

44 package were build:
Fabric ansible ansible-lint...
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/65827
base-commit: f8de2286751a713eeaca9530c7f604300809bea5
