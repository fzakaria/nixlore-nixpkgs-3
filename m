From: "tari" <tari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/21] flexget: 1.2.337 -> 2.8.17
Date: Wed, 04 Jan 2017 08:02:13 +0000
Message-ID: <21636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21636
X-GitHub-Login: tari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Flexget 1.2.337 isn't as old as it sounds (released July 2015) but this update does away with some dependencies on obsolete library versions.

Flexget's state does not upgrade from the old version successfully, so upgrading requires some manual intervention.

###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [x] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/21636
base-commit: f48cd9503dd0e56b7bde6a9d997acf5f8d2c1900
