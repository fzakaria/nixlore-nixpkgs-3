From: "tasmo" <tasmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/74] newsboat: init at 2.10.1
Date: Wed, 15 Nov 2017 22:47:02 +0000
Message-ID: <31719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31719
X-GitHub-Login: tasmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A fork of Newsbeuter, an RSS/Atom feed reader for the text console.

###### Motivation for this change

Because [Newsbeuter is not actively maintained](https://github.com/akrennmair/newsbeuter/#abandoned-an-actively-maintained-fork-is-available-in-newsboat-repo) anymore.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/31719
base-commit: b821f35fe1db6f767db0a5b11cbcf65d0caf100a
