From: "jfrankenau" <jfrankenau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] urlscan: 0.8.3 -> 0.8.6
Date: Mon, 03 Jul 2017 20:58:55 +0000
Message-ID: <27102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27102
X-GitHub-Login: jfrankenau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Update.

Moved from python-packages.nix to all-packages.nix because this is not a Python library but just a Python application.

This package also builds successfully with Python 2 and 3. I've decided to go with Python 3.

###### Things done

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
cc @dpaetzel

---
GitHub: https://github.com/NixOS/nixpkgs/pull/27102
base-commit: 9ccdf60be6bf512918e951ef2cdc75dfd2149442
