From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Prometheus: Misc updates
Date: Mon, 29 Feb 2016 18:33:55 +0000
Message-ID: <13578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13578
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done:
- [X] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- [X] Built on platform(s): NixOS
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
###### More

cc @benley 

This bumps Prometheus past the recent API change to Alertmanager. 0.17.0 is still a release candidate, but it's been solid in my experience, and the changes are relevant to my plans for integrating it with NixOS. (I don't want to write alertmanager integration twice.)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13578
base-commit: b0f70e2ebb445a73f011ab6980a5abbd45d3410b
