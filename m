From: "luispedro" <luispedro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pythonPackages.imread: add webp support
Date: Sun, 13 Mar 2016 15:46:02 +0000
Message-ID: <13891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13891
X-GitHub-Login: luispedro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done:
- [x] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- [x] Built on platform(s): NixOS
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`: none do
- [x] Tested execution of all binary files (usually in `./result/bin/`): tested python packages
- [x] Fits [CONTRIBUTING.md]
###### More

pkg-config needs to be present at build time for webp support to be
auto-detected by the build script.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13891
base-commit: d39b1db400bb2ab79a83964d54eec6535427f078
