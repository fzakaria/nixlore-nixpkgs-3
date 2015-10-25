From: "Axiomatic-" <Axiomatic-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: flash plugin via PPAPI -> NPAPI: how should I add this package?
Date: Sun, 25 Oct 2015 03:46:12 +0000
Message-ID: <10591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10591
X-GitHub-Login: Axiomatic-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package is [freshplayerplugin](https://github.com/i-rinat/freshplayerplugin/).

I have a working .nix [here](https://github.com/Axiomatic-/nixpkgs/blob/master/pkgs/applications/networking/browsers/mozilla-plugins/fresh-player-plugin/default.nix) for it, however it requires `libpepflashplayer.so` to actually function. 

Should my package provide `libpepflashplayer.so` or should the user have to download the file, and specify where to find it via `~/.config/freshwrapper.conf`?

There is a package on the Arch Linux AUR has direct links to `libpepflashplayer.so` which one can see [here](https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=chromium-pepper-flash-standalone) so providing `libpepflashplayer.so` is not extremely hard.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10591
