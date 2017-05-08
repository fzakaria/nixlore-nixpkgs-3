From: "cmacrae" <cmacrae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] kbfs service: init
Date: Mon, 08 May 2017 08:01:21 +0000
Message-ID: <25610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25610
X-GitHub-Login: cmacrae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
It'd be nice to have a Keybase File System service on NixOS.  
There's already been interest expressed (#22603).  

These changes will lend themselves to those using any Keybase clients (CLI or GUI) by providing a `kbfs` mount. 

###### Things done

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/25610
base-commit: 0eff1d9f2af05353a827a3896ebcc2bce20d2fdd
