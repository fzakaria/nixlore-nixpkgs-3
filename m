From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Nethack cross
Date: Thu, 20 Sep 2018 17:47:05 +0000
Message-ID: <47023.c423273273@nixpkgs.nixlore.dev>
In-Reply-To: <47023@nixpkgs.nixlore.dev>
References: <47023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47023#issuecomment-423273273
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47023&attempt_id=4f8f3f8b-2c8c-4864-987a-d67f2deed8ae)

Attempted: pkgsCross.raspberryPi.nethack, pkgsCross.aarch64-multiplatform.nethack, nethack, nethack-qt

Partial log (click to expand)
```
shrinking /nix/store/zdqy2cvcvnzvqfni4f95jysjsdkyq5wl-nethack-3.6.1-aarch64-unknown-linux-gnu/libexec/nethack/dlb
shrinking /nix/store/zdqy2cvcvnzvqfni4f95jysjsdkyq5wl-nethack-3.6.1-aarch64-unknown-linux-gnu/libexec/nethack/dgn_comp
shrinking /nix/store/zdqy2cvcvnzvqfni4f95jysjsdkyq5wl-nethack-3.6.1-aarch64-unknown-linux-gnu/games/lib/nethackdir/recover
shrinking /nix/store/zdqy2cvcvnzvqfni4f95jysjsdkyq5wl-nethack-3.6.1-aarch64-unknown-linux-gnu/games/lib/nethackdir/nethack
aarch64-unknown-linux-gnu-strip is /nix/store/nncs4b6jsbfzx9c8i3p27qrj3z74fh9d-aarch64-unknown-linux-gnu-binutils-2.30/bin/aarch64-unknown-linux-gnu-strip
stripping (with command aarch64-unknown-linux-gnu-strip and flags -S) in /nix/store/zdqy2cvcvnzvqfni4f95jysjsdkyq5wl-nethack-3.6.1-aarch64-unknown-linux-gnu/libexec  /nix/store/zdqy2cvcvnzvqfni4f95jysjsdkyq5wl-nethack-3.6.1-aarch64-unknown-linux-gnu/bin
patching script interpreter paths in /nix/store/zdqy2cvcvnzvqfni4f95jysjsdkyq5wl-nethack-3.6.1-aarch64-unknown-linux-gnu
/nix/store/zdqy2cvcvnzvqfni4f95jysjsdkyq5wl-nethack-3.6.1-aarch64-unknown-linux-gnu/games/nethack: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/zdqy2cvcvnzvqfni4f95jysjsdkyq5wl-nethack-3.6.1-aarch64-unknown-linux-gnu...
error: build of '/nix/store/j3q7912ysgmgi4f0grk6zlihwpn1gd06-nethack-qt-3.6.1.drv' failed
```
