From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] Update Enlightenment, rename e19 -> enlightenment, drop e16
Date: Sat, 12 Mar 2016 00:07:57 +0000
Message-ID: <13850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13850
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done:
- [x] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- [x] Built on platform(s): NixOS 
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
###### More

This updates Enlightenment to the next point release (with libraries updated to the next major release), drops e16 and renames e19 -> enlightenment. Tested in VM and by my friend (who used it for several days).

See #12599, #13428 for background and discussion. cc @matejc @ftrvxmtrx

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13850
base-commit: 5e6798d7b7efbd14fb250ad9003d2977146d30d6
