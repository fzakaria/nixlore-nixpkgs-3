From: "mbbx6spp" <mbbx6spp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] purescript: 0.13.4 -> 0.13.5
Date: Wed, 27 Nov 2019 01:06:14 +0000
Message-ID: <74300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74300
X-GitHub-Login: mbbx6spp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

A new PureScript compiler version has been released (v0.13.5).

macOS:
```
$ nix-prefetch-url https://github.com/purescript/purescript/releases/download/v0.13.5/macos.tar.gz                    
[5.8 MiB DL]
path is '/nix/store/vfsbcg2jim2iwsj61cjf545ivpks7p6z-macos.tar.gz'
19bb50m0cd738r353blgy21d842b3yj58xfbplk7bz59jawj9lym
```
Linux:
```
$ nix-prefetch-url https://github.com/purescript/purescript/releases/download/v0.13.5/linux64.tar.gz                  
[9.9 MiB DL]
path is '/nix/store/3cl0468mg9l9r7vmpha0fa0mv2h5gv2q-linux64.tar.gz'
016wvwypgb4859f0n1lqsqv9a8cca2y8g7d6ffvzx6rncd115gxi
```
###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @

---
GitHub: https://github.com/NixOS/nixpkgs/pull/74300
base-commit: 6d7145b96666e828d868d3b226f0141c44e89849
