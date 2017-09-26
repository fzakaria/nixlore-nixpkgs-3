From: "stesie" <stesie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] kea: fix path to pg_config
Date: Tue, 26 Sep 2017 10:52:27 +0000
Message-ID: <29800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29800
X-GitHub-Login: stesie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

refs commit b0280f598e4b3f6ebf33ad2115734e4735df443a

###### Motivation for this change

kea build was also broken by commit b0280f598e4b3f6ebf33ad2115734e4735df443a

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/29800
base-commit: 1d163835c8c681f3fc56fc488c67edbbf8f63fe4
