From: "rbasso" <rbasso@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] exercism: init at 2.3.0
Date: Wed, 02 Nov 2016 19:16:50 +0000
Message-ID: <20106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20106
X-GitHub-Login: rbasso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi!

I'm new to *Nix* and this is my first PR here, so please be extra-cautious.

###### Motivation for this change

This package was accidentally removed from *nixpkgs* by #16017, as mentioned in https://github.com/NixOS/nixpkgs/issues/19597#issuecomment-254052165.

Considering that the removed version was more than a year old, I decided to rewrite it from scratch using the latest release.

###### Things done

- [X] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] OS X
   - [ ] Linux
- [X] ~~Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`~~ n/a
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Fixes #19597.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/20106
base-commit: aa39f651749812117191c9cf94d929aa94461d73
