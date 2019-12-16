From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.jaraco_text: 3.1 -> 3.2.0
Date: Mon, 16 Dec 2019 04:38:40 +0000
Message-ID: <75740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75740
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
going through @r-ryantm logs

cleaned up the expression a lot as well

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
```
[2 built, 0.0 MiB DL]
https://github.com/NixOS/nixpkgs/pull/75740
9 package were built:
errbot python27Packages.jaraco_collections python27Packages.jaraco_text python37Packages.irc python37Packages.jaraco_collections python37Packages.jaraco_text python38Packages.irc python38Packages.jaraco_collections python38Packages.jaraco_text
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/75740
base-commit: 9af73d932662e91312493f7721601a262b15f801
