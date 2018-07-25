From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] grafana: 5.2.1 -> 5.2.2
Date: Wed, 25 Jul 2018 15:14:09 +0000
Message-ID: <44093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44093
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
New [patch release](https://github.com/grafana/grafana/releases/tag/v5.2.2) with bug fixes.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
```
$ nix path-info -S /nix/store/5isq75lafy5486ysy2kahqh4av00k5lj-grafana-5.2.1-bin                                               
/nix/store/5isq75lafy5486ysy2kahqh4av00k5lj-grafana-5.2.1-bin	  608157216

$ nix path-info -S /nix/store/krzpwrhw9q73wfsw0vrm7rkvynj9c3sp-grafana-5.2.2-bin                           
/nix/store/krzpwrhw9q73wfsw0vrm7rkvynj9c3sp-grafana-5.2.2-bin	  608160336
```
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/44093
base-commit: f5364327e8c6a35fdafe9f3c2f4b8e4e01fccace
