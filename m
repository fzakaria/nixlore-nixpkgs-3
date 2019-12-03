From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.chainer: 6.4.0 -> 6.5.0
Date: Tue, 03 Dec 2019 00:38:47 +0000
Message-ID: <74871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74871
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Noticed it was broken, decided to bump and add some tests

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @

optuna broken on master
```
[0 built (1 failed), 1 copied (6.3 MiB), 1.4 MiB DL]
error: build of '/nix/store/hmv45ckrsm7v4jcfvqvk95hdslf4h8j5-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/74871
1 package failed to build:
python37Packages.optuna

2 package were built:
python37Packages.chainer python38Packages.chainer
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/74871
base-commit: e3434cd11b43dd8841b13f213c1d3848119dfd8c
