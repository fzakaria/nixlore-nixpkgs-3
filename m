From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] newsboat: 2.16.1 -> 2.17.1
Date: Fri, 27 Sep 2019 07:09:36 +0000
Message-ID: <69634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69634
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

[CHANGELOG](https://github.com/newsboat/newsboat/blob/master/CHANGELOG.md#2171---2019-10-02)

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [x] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
```sh
$ nix path-info -Sh /nix/store/y0cq1ym29a4lwn72r9ylia31xppsviv4-newsboat-2.16.1
/nix/store/y0cq1ym29a4lwn72r9ylia31xppsviv4-newsboat-2.16.1	  84.0M
$ nix path-info -Sh /nix/store/yf82cazi7jhfp7baqq58xchmzqmq647h-newsboat-2.17.1
/nix/store/yf82cazi7jhfp7baqq58xchmzqmq647h-newsboat-2.17.1	  84.8M
```
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @dotlambda, @nicknovitski, @dywedir

---
GitHub: https://github.com/NixOS/nixpkgs/pull/69634
base-commit: 141b7210cb0f4684d8c88f4c870cf1e6663c47a2
