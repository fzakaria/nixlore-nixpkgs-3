From: "Yumasi" <Yumasi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] boxfort: unstable-2019-09-19 -> unstable-2019-10-09
Date: Fri, 08 Nov 2019 11:14:57 +0000
Message-ID: <73037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73037
X-GitHub-Login: Yumasi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An update to the latest BoxFort version. This switches the build system to meson, and fixes a bug with the latest versions of gdb preventing its use for debugging Criterion unit tests.

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [x] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @Thesola10

---
GitHub: https://github.com/NixOS/nixpkgs/pull/73037
base-commit: 6a9ba2f5f483028f5a111862765b8bb9b8a2ed00
