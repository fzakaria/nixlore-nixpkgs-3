From: "Br1ght0ne" <Br1ght0ne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] lazygit: 0.11.3 -> 0.12.3
Date: Wed, 08 Jan 2020 14:13:05 +0000
Message-ID: <77322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77322
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
https://github.com/jesseduffield/lazygit/releases/tag/v0.12.3

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
```
/nix/store/s6z3192c4v9ry9xm1s2vhhzvdx9ks234-lazygit-0.11.3-bin    45.5M
/nix/store/kn02mx68llpdssa01lj2vdimazwg1x84-lazygit-0.12.3-bin    45.9M
```
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @fpletz @equirosa

---
This change is [https://reviewable.io/review_button.svg](https://reviewable.io/reviews/nixos/nixpkgs/77322)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/77322
base-commit: dd6970c82470845ffa40b031311f8d8bff1919f1
