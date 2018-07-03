From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] wire-desktop: 3.0.2816 -> 3.2.2840
Date: Tue, 03 Jul 2018 20:42:00 +0000
Message-ID: <42943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42943
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
There's an update.

Here's the [release notes](https://medium.com/wire-news/wire-for-linux-3-2-2840-57fe28eb0c1d)
and also a [comparison](https://github.com/wireapp/wire-desktop/compare/release%2F3.0.2816...release%2F3.2.2840) to the prior release.

The issues with strange text artifacts seems to have been corrected also.
###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
556194384
405147904
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
I did not test this on **i686-linux**

---
GitHub: https://github.com/NixOS/nixpkgs/pull/42943
base-commit: d12e7b8d17608bb4415c197eb1c12593cd31b9d2
