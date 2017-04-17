From: "zraexy" <zraexy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] grub module: fix efiInstallAsRemovable description
Date: Mon, 17 Apr 2017 22:57:53 +0000
Message-ID: <24978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24978
X-GitHub-Login: zraexy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

https://nixos.org/nixos/options.html#boot.loader.grub.efiinstallasremovable currently errors and fails to display option info when clicked on.
Adds missing opening tag for the first paragraph and closing tag for the last one.
This should be backported to 17.03

###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/24978
base-commit: f0b634c7e838cdd65ac6f73933c99af3f38d0fa8
