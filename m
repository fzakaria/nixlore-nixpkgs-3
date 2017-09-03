From: "BerndAmend" <BerndAmend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] cmake: 3.8.2 -> 3.9.1
Date: Sun, 03 Sep 2017 23:27:27 +0000
Message-ID: <28954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28954
X-GitHub-Login: BerndAmend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Update package to the upstream version.
In addition an option to compile cmake against qt5 has been added.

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
cc @mornfall @ttuegel @lnl7

---
GitHub: https://github.com/NixOS/nixpkgs/pull/28954
base-commit: b41d33319c8da14a48114dd74e00f20d8408fec0
