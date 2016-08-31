From: "svanderburg" <svanderburg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/3]_[WIP]_Replace_npm2nix_generated_package_set_by_a_no?= =?utf-8?q?de2nix_generated_package=E2=80=A6?=
Date: Wed, 31 Aug 2016 10:40:59 +0000
Message-ID: <18151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18151
X-GitHub-Login: svanderburg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Another attempt: now a node2nix generated package set that tracks the master branch (future 16.09).

This PR is a preview -- when it is considered acceptable I will create a new node2nix release (version 1.0.1), regenerate and apply that change set upstream.
###### Things done
- [X] Tested using sandboxing
  ([nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS,
    or option `build-use-chroot` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [X] NixOS
  - [X] OS X
  - [X] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

… set

---
GitHub: https://github.com/NixOS/nixpkgs/pull/18151
base-commit: c4e67a3dc9bf9d592a0c883d0fb124c34eb8378f
