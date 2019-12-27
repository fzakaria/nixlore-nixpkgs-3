From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] osmctools: 0.8.5plus1.4.0 -> 0.9
Date: Fri, 27 Dec 2019 11:38:14 +0000
Message-ID: <76573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76573
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
[version 0.9](https://gitlab.com/osm-c-tools/osmctools/-/tags/0.9)

###### Things done
- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
```sh
$ nix path-info -Sh /nix/store/a311nfxabhnm082lrswsvl1w1z7w11hd-osmctools-0.8.5plus1.4.0
/nix/store/a311nfxabhnm082lrswsvl1w1z7w11hd-osmctools-0.8.5plus1.4.0	 177.4M
$ nix path-info -Sh /nix/store/pfw5mlhxjwdkh3sldrg5m39pba4194rx-osmctools-0.9
/nix/store/pfw5mlhxjwdkh3sldrg5m39pba4194rx-osmctools-0.9	  27.4M
```
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @oxij

---
GitHub: https://github.com/NixOS/nixpkgs/pull/76573
base-commit: 078f33b33bf4c4939c047c6a81ce7db07b3ed506
