From: "aljce" <aljce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] reckon: csv to ledger command line application
Date: Tue, 02 Aug 2016 14:56:48 +0000
Message-ID: <17453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17453
X-GitHub-Login: aljce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Adds a ruby script that can transform CSV files into ledger files.
###### I need help

I dont program in ruby and so I just followed the nixpkg manual on how to build ruby applications.
When I run `nix-build -A reckon` I get the following error:

``` sh
error: attribute ‘source’ missing, at /home/kyle/packages/pkgs/development/ruby-modules/bundler-env/default.nix:35:53
```

Can anyone help me complete this pr?
###### Things done
- [x] Tested using sandboxing
  ([nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS,
    or option `build-use-chroot` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/17453
base-commit: 47024938a2ef8c0d6821e7998dee062b430aebf0
