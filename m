From: "duijf" <duijf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] hivemind: 1.0.4 -> 1.0.6
Date: Thu, 12 Dec 2019 16:23:53 +0000
Message-ID: <75567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75567
X-GitHub-Login: duijf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The `hivemind` application has a new version. [Changelog](https://github.com/DarthSim/hivemind/releases) excerpt:

Build the new version with: `nix-build -A hivemind`
```
v1.0.6
Critical fix for Linux

v1.0.5
Loading environment variables from .env file;
Hivemind options can be set with environment variables;
--no-prefix flag.
```
Build the new version with: `nix-build -A hivemind`

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @sveitser

---
GitHub: https://github.com/NixOS/nixpkgs/pull/75567
base-commit: 6f0ec169fe23c2c8dba0020b8ffc3beb6eae3bed
