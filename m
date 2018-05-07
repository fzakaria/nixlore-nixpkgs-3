From: "helinko" <helinko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libu2f-server: 1.0.1 -> 1.1.0
Date: Mon, 07 May 2018 18:18:36 +0000
Message-ID: <40138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40138
X-GitHub-Login: helinko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Simple upgrade, also the previous version is broken at least with pam_u2f (see issues [1](https://github.com/Yubico/pam-u2f/issues/80) and [2](https://github.com/Yubico/pam-u2f/issues/93))

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

cc @philandstuff

---
GitHub: https://github.com/NixOS/nixpkgs/pull/40138
base-commit: 0b04ed61771d9f4848347d468b73ed581d43f847
