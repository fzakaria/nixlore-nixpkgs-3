From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.datasette: 0.29.3 -> 0.30.2
Date: Sat, 09 Nov 2019 18:40:57 +0000
Message-ID: <73127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73127
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

##### Motivation for this change
noticed it was broken when reviewing #73053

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

python38 broken by python38Packages.websockets:
```
[0 built (3 failed), 1 copied (0.5 MiB), 0.1 MiB DL]
error: build of '/nix/store/i5isg1kam2ggc0psa769krvp2j4bnd9c-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/73127
1 package failed to build:
python38Packages.datasette

1 package were build:
datasette
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/73127
base-commit: 8e1380b981fc8976a8071b7c4d3f269b5afa6969
