From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] webkitgtk: init at 2.12
Date: Sun, 28 Feb 2016 14:40:21 +0000
Message-ID: <13545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13545
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done:
- [ ] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- [x] Built on platform(s): NixOS / Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
  - `nox-review` crashed: https://gist.github.com/bendlas/fcad69ead1c044a291bc probably not related to the change
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

a preview of the 2.12 release, with the b3 jit activated
`hydraPlatforms` is set to `[]` as per 8726c6d50638fea25808e99192ed546657200d87

cc @iyzsong @k0ral

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13545
base-commit: f99a9c067947af06e0d0b4773be67fcd75cab0b3
