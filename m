From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] python3Packages.pylibgen: 2.0.1 -> 2.0.2
Date: Wed, 07 Aug 2019 01:15:02 +0000
Message-ID: <66242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66242
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
noticed it was broken while reviewing one of my other PRs

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @nico202
```
[2 built, 0.0 MiB DL]
https://github.com/NixOS/nixpkgs/pull/66242
2 package were build:
papis python37Packages.pylibgen
```
```
[nix-shell:~/.cache/nix-review/pr-66242]$ ./results/papis/bin/papis --help
Usage: papis [OPTIONS] COMMAND [ARGS]...

Options:
  -h, --help                      Show this message and exit.
...
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/66242
base-commit: 8f5ce70861a5a4a011cc6e8a4af3ca2298790f2e
