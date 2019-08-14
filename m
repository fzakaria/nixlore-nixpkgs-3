From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] antlr4: 4.7.1 -> 4.7.2
Date: Wed, 14 Aug 2019 20:53:26 +0000
Message-ID: <66643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66643
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
fixing updates @r-ryantm cannot.

patched mysqlWorkbench so it looked for the new version as well.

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
/nix/store/hh7mfax21dkp0cb6fr4hjc9cax558mlm-antlr-4.7.2  380.1M
$ nix path-info -Sh ./result
/nix/store/f1pwavzhbi3xlk1468syaykw8aqq2x5l-antlr-4.7.1  380.2M
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/66643
base-commit: f8363c27214d21a682ce18175b9bd577b973ec30
