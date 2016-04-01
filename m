From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lammps: init at 2016-02-16 with serial and mpi builds
Date: Fri, 01 Apr 2016 21:01:56 +0000
Message-ID: <14377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14377
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done:
- [x] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- Built on platform(s)
  - [X] NixOS
  - [ ] OS X
  - [X] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
###### More

Lammps is a scientific package for molecular dynamics. The package is added with serial and mpi support. I have tested to see that is does run the simulations correctly.

This is my first open source contribution so please be extra critical on my commit so I know I am doing it correctly!

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14377
base-commit: 1bcbc4994dd3fd46febc25ee665c444729fb0f26
