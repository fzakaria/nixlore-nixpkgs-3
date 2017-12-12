From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] dovecot: 2.2.32 -> 2.2.33.2, dovecot_pigeonhole: 0.4.20 -> 0.4.21
Date: Tue, 12 Dec 2017 12:51:31 +0000
Message-ID: <32594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32594
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
See https://dovecot.org/list/dovecot-news/2017-October/000360.html, https://dovecot.org/list/dovecot-news/2017-October/000361.html and https://dovecot.org/list/dovecot-news/2017-October/000363.html.

Tested on my own [nixos-mailserver](https://github.com/r-raymond/nixos-mailserver).

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

ping @TealG @rickynils

---
GitHub: https://github.com/NixOS/nixpkgs/pull/32594
base-commit: 24b7408881752fc28fc19dd020c4b866ed2529c1
