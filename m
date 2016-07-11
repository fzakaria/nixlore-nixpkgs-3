From: "adolfogc" <adolfogc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Create package for libqrencode
Date: Mon, 11 Jul 2016 11:33:23 +0000
Message-ID: <16861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16861
X-GitHub-Login: adolfogc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Create package for libqrencode, a library written in C for encoding data in QR Code symbols. See more information about this library at: https://fukuchi.org/works/qrencode/
###### Things done
- [ ] Tested using sandboxing
  ([nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS,
    or option `build-use-chroot` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [ ] NixOS
  - [X] OS X
  - [ ] Linux
- [X] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/16861
base-commit: 1a802e729d99ccde096884388940acab137f8ba8
