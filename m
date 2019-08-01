From: "AtkinsChang" <AtkinsChang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] kustomize: 3.0.0 -> 3.1.0
Date: Thu, 01 Aug 2019 19:36:18 +0000
Message-ID: <65746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65746
X-GitHub-Login: AtkinsChang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Bump to latest release : [release notes](https://github.com/kubernetes-sigs/kustomize/blob/master/docs/v3.1.0.md).

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @vdemeester

---
GitHub: https://github.com/NixOS/nixpkgs/pull/65746
base-commit: a8d45e7fc3656895fc26ff334055a8a27327f96f
