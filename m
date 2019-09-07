From: "wldhx" <wldhx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] WIP nixos/sks: init script: build from .{gpg=>pgp} files
Date: Sat, 07 Sep 2019 00:38:39 +0000
Message-ID: <68238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68238
X-GitHub-Login: wldhx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
All current dumps seem to do .pgp, e.g. https://keys.niif.hu/keydump/, http://stueve.us/keydump/.
###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @primeos @calbrecht @jcumming

---
GitHub: https://github.com/NixOS/nixpkgs/pull/68238
base-commit: 5db81b646a0d7e5f65e76793368415aac91aacaa
