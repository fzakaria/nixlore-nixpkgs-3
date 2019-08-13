From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] bdsync: 0.10.1 -> 0.11.1
Date: Tue, 13 Aug 2019 22:03:06 +0000
Message-ID: <66590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66590
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
fixing builds that @r-ryantm fails to update

cleaned up the expression a bit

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

cc @
```
$ nix path-info -Sh ./result
/nix/store/y1xw32lsdj159lkvqhjs838xai4lnmx7-bdsync-0.10.1         30.5M
$ nix path-info -Sh ./result
/nix/store/175gg3bmcfrbc98q6xza9lbjdlhh019p-bdsync-0.11.1         30.5M
```
```
[2 built, 0.0 MiB DL]
https://github.com/NixOS/nixpkgs/pull/66590
1 package were build:
bdsync
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/66590
base-commit: dae42566dbee37a3b7a609fa86eca9618f4f4b67
