From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] btrbk: 0.28.0 -> 0.28.3
Date: Wed, 14 Aug 2019 17:49:23 +0000
Message-ID: <66631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66631
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
fixing updates @r-ryantm  cannot.

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @the-kenny
```
$ nix path-info -Sh ./result
/nix/store/jsv5rvjmj8b3pma6kdnwzq0gvq1155y2-btrbk-0.28.3         157.2M
$ nix path-info -Sh ./result
/nix/store/g6l7dcycr9ssdgca2y9qsnnbiqh4586p-btrbk-0.28.0         157.2M
```
```
[1 built, 0.0 MiB DL]
1 package were build:
btrbk
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/66631
base-commit: 19b043fe845eeb2432c0b11e1a4b396e153b0eb5
