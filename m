From: "Br1ght0ne" <Br1ght0ne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] restic: 0.9.5 -> 0.9.6
Date: Wed, 18 Dec 2019 16:14:14 +0000
Message-ID: <75880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75880
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
https://github.com/restic/restic/releases/tag/v0.9.6

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
```
/nix/store/dzqrqh2s111rzlji10qpraz7j0yi5ynp-restic-0.9.5-bin      20.8M
/nix/store/bs8380hc0d0rq1py616hh56xx2ckis23-restic-0.9.6-bin      19.7M
```
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @mbrgm

---
This change is [https://reviewable.io/review_button.svg](https://reviewable.io/reviews/nixos/nixpkgs/75880)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/75880
base-commit: 4cccc3c543bd9b9cf289f44b610e866a743e5124
