From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] axel: 2.17.3 -> 2.17.5
Date: Wed, 14 Aug 2019 02:57:35 +0000
Message-ID: <66602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66602
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Fixing updates that @r-ryantm is unable to.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @pSub
```
$ nix path-info -Sh ./result
/nix/store/jwsny62kmkmr5rnayfpsdjxc4wmwhrfq-axel-2.17.3   30.5M
$ nix path-info -Sh ./result
/nix/store/5cm5a09vfn894fx9alswq338d4yj2477-axel-2.17.5   30.6M
```
```
[1 built, 0.0 MiB DL]
https://github.com/NixOS/nixpkgs/pull/66602
1 package were build:
axel
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/66602
base-commit: d9eeb35588190aa333a71cf32d2bbf379908e43f
