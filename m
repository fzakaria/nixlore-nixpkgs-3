From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/2]_fwupd:_1.3.9_=E2=86=92_1.4.0?=
Date: Mon, 30 Mar 2020 07:08:24 +0000
Message-ID: <83755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83755
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
**jcat**
Will be needed by fwupd in the future

https://blogs.gnome.org/hughsie/2020/03/23/initial-release-of-jcat/

~~Installed tests fail at the moment: https://github.com/hughsie/libjcat/issues/19~~

**fwupd**

https://github.com/fwupd/fwupd/releases/tag/1.4.0
https://github.com/fwupd/fwupd/commit/a3d6ee0e29f333587dce1c68e153130a7d4b637f

Installed tests fail: https://github.com/fwupd/fwupd/issues/2007

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/83755
base-commit: 35eb7793a3c110894c44a57d78e4afc9b7e87ef6
