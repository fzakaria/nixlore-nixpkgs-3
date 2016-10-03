From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pythonPackages.django_1_10: 1.10.1 -> 1.10.2
Date: Mon, 03 Oct 2016 12:11:49 +0000
Message-ID: <19193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19193
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

`python35Packages.file_browser` was broken before this update, and it still fail the `nox-review` check.

This bugfix release should probably be backported to `release-16.09`.
###### Things done
- [X] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [X] NixOS
  - [ ] OS X
  - [ ] Linux
- [X] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"` (previously broken packages still fail)
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

This is a bugfix release.

See https://docs.djangoproject.com/en/1.10/releases/1.10.2/

---
GitHub: https://github.com/NixOS/nixpkgs/pull/19193
base-commit: ef8e8afb487de89d9aa988edef78d47783e17784
