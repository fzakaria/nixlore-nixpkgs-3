From: "HectorAE" <HectorAE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] purple-matrix: init at 2016-07-11
Date: Wed, 03 Aug 2016 18:48:49 +0000
Message-ID: <17488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17488
X-GitHub-Login: HectorAE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This Pidgin plugin is needed to connect directly to a Matrix homeserver without using an XMPP bridge or other protocol bridge.
###### Things done
- [ ] Tested using sandboxing
  ([nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS,
    or option `build-use-chroot` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"` **Nothing depends on this package**
- [x] Tested execution of all binary files (usually in `./result/bin/`) **Shared library successfully loaded by Pidgin**
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/17488
base-commit: ca81eef7538f1be7a7e1bc3466594ae030738977
