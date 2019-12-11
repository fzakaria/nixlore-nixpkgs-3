From: "Br1ght0ne" <Br1ght0ne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] keybase,keybase-gui: 5.0.0 -> 5.1.1
Date: Wed, 11 Dec 2019 21:56:29 +0000
Message-ID: <75531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75531
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
https://github.com/keybase/client/releases/tag/v5.1.1

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
```
[3 built, 2 copied (4.2 MiB), 1.2 MiB DL]
3 package were built:
kbfs keybase keybase-gui
```
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @carlsverre @np @rvolosatovs @puffnfresh

---
This change is [https://reviewable.io/review_button.svg](https://reviewable.io/reviews/nixos/nixpkgs/75531)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/75531
base-commit: 8af07181d05e9aff10558847f92bdb9aea18d322
