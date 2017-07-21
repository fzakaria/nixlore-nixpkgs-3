From: "sauyon" <sauyon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Add solid-server to the list of node packages
Date: Fri, 21 Jul 2017 02:08:28 +0000
Message-ID: <27530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27530
X-GitHub-Login: sauyon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Adding solid-server node package

###### Things done

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

I'm pretty sure this package should also include systemd units and configuration for the solid server, but I was unsure about where to put those files.

EDIT: I also didn't commit commit the `node-packages-v*.nix` files because they contained a lot of unrelated changes.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/27530
base-commit: 88c16a63c6e4355f1e7f78e1727f19a1c8eabee0
