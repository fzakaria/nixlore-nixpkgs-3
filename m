From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Adding @0x4A6F to maintainers.nix
Date: Wed, 14 Feb 2018 22:17:04 +0000
Message-ID: <34984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34984
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Trying to add my handle @0x4A6F to maintainers, to contribute to nixpkgs.

Looking forward for inclusion of #34842.

###### Things done

Adding github handle starting with decimal to maintainers.nix, but this will break nix expression.
nix-repl lib/maintainers.nix 
```
Welcome to Nix version 1.11.16. Type :? for help.

Loading ‘lib/maintainers.nix’...
error: syntax error, unexpected INT, at /home/user/repositories/github.com/0x4A6F/nixpkgs-origin/lib/maintainers.nix:10:3
```

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/34984
base-commit: ca7b1e64d78b1ecf49fb29462fa3c4a118fa9195
