From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] update some elementary thirdparty apps
Date: Wed, 31 Oct 2018 22:52:40 +0000
Message-ID: <49560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49560
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Notes
- spice-up
https://github.com/NixOS/nixpkgs/commit/866984a80019767f72a7313894c8231de0c7759e obsoletes https://github.com/NixOS/nixpkgs/pull/45950/commits/2d07540c300081bbc0a0893f31bfd5a82198ca4e in the `gnome-3.30` branch.

- bookworm
not at a release because they switched to meson, and for some reason patching it wouldn't work.

- nasc
There's a meson port pr that looks good https://github.com/parnold-x/nasc/pull/98

Also finishes https://github.com/NixOS/nixpkgs/pull/49431

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
cc @jtojnar

---
GitHub: https://github.com/NixOS/nixpkgs/pull/49560
base-commit: a3dbeed475de3cf8c6688eb3a4a31ac61c8c1d13
