From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] tasksh: init at 1.0.0
Date: Fri, 04 Mar 2016 21:03:19 +0000
Message-ID: <13681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13681
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done:
- [x] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- [X] Built on platform(s): NixOS
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

cc @marcweber @jgeerds (taskwarrior maintainers)

---

I'm not sure whether it makes sense to make taskwarrior itself a `propagatedBuildInput` here, as this package is senseless without taskwarrior (I did not test running it without taskwarrior in scope, actually).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13681
base-commit: f355b3994387003f32d4c3d02491555b011c811a
