From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xfsprogs: fix cross compilation
Date: Thu, 29 Nov 2018 12:12:45 +0000
Message-ID: <51170.c442811918@nixpkgs.nixlore.dev>
In-Reply-To: <51170@nixpkgs.nixlore.dev>
References: <51170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51170#issuecomment-442811918
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51170&attempt_id=26a0894e-1f18-4662-a3aa-493b4ee8bde0)

Attempted: pkgsCross.aarch64-multiplatform.xfsprogs

The following builds were skipped because they don't evaluate on x86_64-darwin: xfsprogs

Partial log (click to expand)
```
cannot build derivation '/nix/store/kf4wgmddnp6g2pdj5viqaa99cm858jhy-python2.7-setuptools-40.4.3.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/4fwzbzf1knxnnhsmnpq7d49ydw6h1pfa-zlib-1.2.11-aarch64-unknown-linux-gnu.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/d6ng8jpl0ch6fw2cc81347q0pgf6byam-cracklib-2.9.6-aarch64-unknown-linux-gnu.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/2qh4r8774pjpqnbia6jjy43yn9hj5v9h-gnome-doc-utils-0.20.10.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/qd8lapz3akk28mfy5yb3v1rfdb47gm96-readline-6.3p08-aarch64-unknown-linux-gnu.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/vv1aifnnxs76f6drc6jwwwj7g124s36c-linux-pam-1.3.0-aarch64-unknown-linux-gnu.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/jb0dfrdzwzi5bhvsaylz2szwpv2mck4l-shadow-4.6-aarch64-unknown-linux-gnu.drv': 13 dependencies couldn't be built
cannot build derivation '/nix/store/d98whwyanzdnfwgzm18s5xn2wsl9vim2-util-linux-2.33-aarch64-unknown-linux-gnu.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/86kkq6a220rl9dcjf94xry4d0jq3qif1-xfsprogs-4.14.0-aarch64-unknown-linux-gnu.drv': 8 dependencies couldn't be built
error: build of '/nix/store/86kkq6a220rl9dcjf94xry4d0jq3qif1-xfsprogs-4.14.0-aarch64-unknown-linux-gnu.drv' failed
```
