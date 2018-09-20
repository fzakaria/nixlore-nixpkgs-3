From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Nethack cross
Date: Thu, 20 Sep 2018 18:18:15 +0000
Message-ID: <47023.c423283139@nixpkgs.nixlore.dev>
In-Reply-To: <47023@nixpkgs.nixlore.dev>
References: <47023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47023#issuecomment-423283139
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47023&attempt_id=2c046700-4f8e-4da2-8789-ed021ae95904)

Attempted: pkgsCross.raspberryPi.nethack, pkgsCross.aarch64-multiplatform.nethack

Partial log (click to expand)
```
shrinking /nix/store/qp434967803ffgjsgdbfvf1z6nikncrx-nethack-3.6.1-aarch64-unknown-linux-gnu/libexec/nethack/lev_comp
shrinking /nix/store/qp434967803ffgjsgdbfvf1z6nikncrx-nethack-3.6.1-aarch64-unknown-linux-gnu/games/lib/nethackdir/nethack
shrinking /nix/store/qp434967803ffgjsgdbfvf1z6nikncrx-nethack-3.6.1-aarch64-unknown-linux-gnu/games/lib/nethackdir/recover
aarch64-unknown-linux-gnu-strip is /nix/store/nncs4b6jsbfzx9c8i3p27qrj3z74fh9d-aarch64-unknown-linux-gnu-binutils-2.30/bin/aarch64-unknown-linux-gnu-strip
stripping (with command aarch64-unknown-linux-gnu-strip and flags -S) in /nix/store/qp434967803ffgjsgdbfvf1z6nikncrx-nethack-3.6.1-aarch64-unknown-linux-gnu/libexec  /nix/store/qp434967803ffgjsgdbfvf1z6nikncrx-nethack-3.6.1-aarch64-unknown-linux-gnu/bin
patching script interpreter paths in /nix/store/qp434967803ffgjsgdbfvf1z6nikncrx-nethack-3.6.1-aarch64-unknown-linux-gnu
/nix/store/qp434967803ffgjsgdbfvf1z6nikncrx-nethack-3.6.1-aarch64-unknown-linux-gnu/games/nethack: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/qp434967803ffgjsgdbfvf1z6nikncrx-nethack-3.6.1-aarch64-unknown-linux-gnu...
/nix/store/kwqszxkr7rnqdpbrh39qmka7f854jx7g-nethack-3.6.1-armv6l-unknown-linux-gnueabihf
/nix/store/qp434967803ffgjsgdbfvf1z6nikncrx-nethack-3.6.1-aarch64-unknown-linux-gnu
```
