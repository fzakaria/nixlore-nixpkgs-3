From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] Mark packages as broken: asterisk, cryptopp, redmine, moodle, opera, openstack-neutron, mesos
Date: Wed, 28 Sep 2016 12:55:46 +0000
Message-ID: <19040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19040
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

These are packages that were difficult to upgrade and have outstanding security issues.

See: https://github.com/NixOS/nixpkgs/issues/18856

Note: if a maintainer fixes the bug, we'd rather not mark them broken :)

Maintainers / Contributors:
- @auntieNeo 
- @dasjoe
- @civodul
- @garbas
- @domenkozar 
- @cstrahan 
- @kevincox 
- @offlinehacker 
- @rushmorem 
- @edolstra 
###### Things done
- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [ ] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/19040
base-commit: 90e9ad21061f6b598be5d2d870c2fdc1e852aef2
