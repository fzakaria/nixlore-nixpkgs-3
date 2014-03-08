From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pythonPackages: new pypi2nix implementation
Date: Sat, 08 Mar 2014 22:54:11 +0000
Message-ID: <1903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1903
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The new pypi2nix implementation (maybe the last one :P), **do not merge it yet!**

**Project page:** https://github.com/offlinehacker/pypi2nix

This will be released soon, but currently it's up to nix/python developers to **test it and report any problems**. Also buildout versions parsing support has to be added asoap( @garbas ?). There's also one new file **python-overrrides.nix** where you speciffy nix overrides for generated packages. For additional documentation please reffer to project page.

To install:
- merge/cherry-pick this branch
- install `pythonPackages.pypi2nix`

To test:
- run: `pypi2nix pkgs/top-level/python-packages.json pkgs/top-level/python-packages-generated.nix`
- update: `pypi2nix --update pkgs/top-level/python-packages.json pkgs/top-level/python-packages-generated.nix`

@garbas @iElectric @matejc you might be intereseted.

Thanks for all the support :)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1903
base-commit: 57e0371f125ca83537f69946386b7cc4fc7ba65f
