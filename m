From: "ryanpeach" <ryanpeach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Feature/gpup
Date: Sat, 04 Jan 2020 01:41:04 +0000
Message-ID: <76917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76917
X-GitHub-Login: ryanpeach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

It's my first nixpkg, and I need some help with it :)

Just want to install gpup from the given repo.

###### Things done

None of these yet, I'm trying to use nix-build and nix-env to try to install it on my pc.

When I run `nix-env -f . -qaP gpup` I don't see my package (from the root of my local nixpkgs).

When I run `nix-build gpup` from `pkgs/development/tools' I get `can not auto call a function that has an argument without a default vavlue ('stdenv')`

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @

---
GitHub: https://github.com/NixOS/nixpkgs/pull/76917
base-commit: b40fc3a56b51a00e91e016f74e68b5614789ac80
