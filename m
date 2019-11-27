From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] josm: 15390 -> 15492
Date: Wed, 27 Nov 2019 07:15:58 +0000
Message-ID: <74311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74311
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
[Changelog (2019-11-02: Stable release 15492)](https://josm.openstreetmap.de/wiki/Changelog#stable-release-19.10)

###### Things done
- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
```sh
$ nix path-info -Sh /nix/store/winjkf1598jb8j6qc5wx39hkqy11lhdq-josm-15390
/nix/store/winjkf1598jb8j6qc5wx39hkqy11lhdq-josm-15390	   1.0G
$ nix path-info -Sh /nix/store/ywnk2558hvr27z8p2pf29l6g0gx1yiw9-josm-15492
/nix/store/ywnk2558hvr27z8p2pf29l6g0gx1yiw9-josm-15492	   1.0G
```
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @rycee

---
GitHub: https://github.com/NixOS/nixpkgs/pull/74311
base-commit: 1b5df99e7aefbeb7e0566bf819f502908399488c
