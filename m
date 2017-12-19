From: "berce" <berce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Orca: init 3.26.0
Date: Tue, 19 Dec 2017 21:44:53 +0000
Message-ID: <32866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32866
X-GitHub-Login: berce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Also visually impaired people should be able to enjoy the magic of nix.
Orca is part of Gnome.

It builds, some parts run.
~~The main issue is with `gst-python` now. I 'd like some help to fix this.~~

Braille won't be supported until `brlapi` ~~and `liblouis`~~ becomes available.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/32866
base-commit: 73050d3b207a697b30c0c2d38fb0a0ae1b54b28e
