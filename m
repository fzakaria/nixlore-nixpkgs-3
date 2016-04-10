From: "NicolasPetton" <NicolasPetton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] totem: build with gst-libav and gst-plugins-ugly
Date: Sun, 10 Apr 2016 17:13:01 +0000
Message-ID: <14573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14573
X-GitHub-Login: NicolasPetton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done
- [x] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

Without `gst-libav`, totem is unable to play most video files.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14573
base-commit: 7e7a614aaa9aaa05adde92225a709505575f2df3
