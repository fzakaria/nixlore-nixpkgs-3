From: "sheenobu" <sheenobu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] freeradius: init at 3.0.11
Date: Sun, 13 Mar 2016 07:38:38 +0000
Message-ID: <13877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13877
X-GitHub-Login: sheenobu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done:
- [ ] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- [ ] Built on platform(s): NixOS / OSX / Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

_Please note, that points are not mandatory, but rather desired._

Initial package has been created. However, the configuration system is very modular (sites-enabled, sites-available, modules-enabled, etc) so the service configuration seems non-trivial. Would like some input. Have an initial service configuration here: https://gist.github.com/sheenobu/4d8b29895b7a419a4ec5

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13877
base-commit: 11c486cd1965815acfff78e10527b3b2b83a3778
