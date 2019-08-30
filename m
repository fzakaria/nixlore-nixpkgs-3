From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] exempi: 2.4.5 -> 2.5.1
Date: Fri, 30 Aug 2019 18:04:18 +0000
Message-ID: <67782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67782
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
fixing more @r-ryantm failed updates

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @
```
[63 built, 506 copied (1532.4 MiB), 336.4 MiB DL]
https://github.com/NixOS/nixpkgs/pull/67782
35 package were build:
deja-dup dropbox-cli empathy exempi gnome-photos gnome3.cheese gnome3.eog gnome3.file-roller gnome3.gnome-books gnome3.gnome-boxes gnome3.gnome-contacts gnome3.gnome-control-center gnome3.gnome-documents gnome3.gnome-terminal gnome3.gnome-tweak-tool gnome3.gnome-user-share gnome3.nautilus gnome3.nautilus-python gnome3.totem gnome3.tracker-miners gnomeExtensions.gsconnect mate.atril mate.caja mate.caja-dropbox mate.caja-extensions mate.caja-with-extensions mate.engrampa mate.eom mate.mate-user-share mate.python-caja ocrmypdf pantheon.extra-elementary-contracts python27Packages.python-xmp-toolkit python37Packages.pikepdf python37Packages.python-xmp-toolkit
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/67782
base-commit: 4388f7709a8770f99c9f103354b8054da4d2652d
