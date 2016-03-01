From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] openssh: 7.1p2 -> 7.2p1
Date: Tue, 01 Mar 2016 17:20:57 +0000
Message-ID: <13595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13595
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done:
- [ ] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- [x] Built on platform(s): Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

I didn't run nix-build with `--option build-use-chroot true` when initially testing and when I tried again later with the option, everything was already built so it didn't build again. I'm not sure how to force it to rebuild.
I didn't run the `nix-shell -p nox --run "nox-review wip"` command in the interest of time, but I did recompile the pkgs I do use that depend on openssh.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13595
base-commit: bf4cafd1ddbd7c396a9df6a5d0fb02f2b7d21896
