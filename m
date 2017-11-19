From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] documentation: python3Packages is python36Packages
Date: Sun, 19 Nov 2017 01:21:24 +0000
Message-ID: <31810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31810
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

From an IRC conversation, it seems the documentation wasn't updated in 66f7398

Ref: https://github.com/NixOS/nixpkgs/blob/release-17.09/pkgs/top-level/all-packages.nix#L6569

> ###### Question:
>
> This will need to also be applied on master, should it have been instead targetting master and cherry-picked in 17.09?

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

I won't lie, this was edited through the Github interface, nothing was built.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/31810
base-commit: 3bd9bc1fc8ac78c2a6ed6d17c2618f94a5f107fe
