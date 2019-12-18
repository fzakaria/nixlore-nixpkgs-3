From: "jojosch" <jojosch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] phpPackages.protobuf: 3.11.1 -> 3.11.2
Date: Wed, 18 Dec 2019 08:52:25 +0000
Message-ID: <75855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75855
X-GitHub-Login: jojosch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

https://github.com/protocolbuffers/protobuf/releases/tag/v3.11.2 fixes the build with PHP 7.4.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

Result of `nix-review` [1](https://github.com/Mic92/nix-review)

  6 package were built:
- php72Packages-unit.protobuf
  - php72Packages.protobuf
  - php73Packages-unit.protobuf
  - php73Packages.protobuf
  - php74Packages-unit.protobuf
  - php74Packages.protobuf

###### Notify maintainers

cc @

---
GitHub: https://github.com/NixOS/nixpkgs/pull/75855
base-commit: 2e3d5051b0c16f97082aa740ef56ec357e6b8aee
