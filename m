From: "Br1ght0ne" <Br1ght0ne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] caddy: 1.0.3 -> 1.0.4
Date: Mon, 02 Dec 2019 14:20:48 +0000
Message-ID: <74833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74833
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
https://github.com/caddyserver/caddy/releases/tag/v1.0.4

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
$ nix path-info -Sh /nix/store/qxym7h0ni197r0aw7ggadd2936c8y6ay-caddy-1.0.3
/nix/store/qxym7h0ni197r0aw7ggadd2936c8y6ay-caddy-1.0.3   45.5M
$ nix path-info -Sh /nix/store/hc3fxbfwiawr0hyc11869a44gkrjy00l-caddy-1.0.4
/nix/store/hc3fxbfwiawr0hyc11869a44gkrjy00l-caddy-1.0.4   46.3M
```
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @rushmorem @fpletz @zimbatm

---
This change is [https://reviewable.io/review_button.svg](https://reviewable.io/reviews/nixos/nixpkgs/74833)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/74833
base-commit: 8b1772c2f40291b295b5bb7d8bb763cc1810b37f
