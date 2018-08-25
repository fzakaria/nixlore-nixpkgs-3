From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Gnome cleanup
Date: Sat, 25 Aug 2018 22:00:40 +0000
Message-ID: <45627.c415999296@nixpkgs.nixlore.dev>
In-Reply-To: <45627@nixpkgs.nixlore.dev>
References: <45627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45627#issuecomment-415999296
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45627&attempt_id=7137e03e-61f5-4cf4-9d9f-7d5aca192e07)

Attempted: gnome3.gnome-desktop, gnome3.gnome-keyring, modemmanager, pan, umockdev, xfce.xfce4-settings

Partial log (click to expand)
```
checking for references to /build in /nix/store/nkc7z5s1dqb1d7vfw5mxywrah6sfbqdl-libsecret-0.18.5...
shrinking RPATHs of ELF executables and libraries in /nix/store/lgb8cqr51kv381qw5hg41194qiz7q67a-libsecret-0.18.5-dev
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/lgb8cqr51kv381qw5hg41194qiz7q67a-libsecret-0.18.5-dev/lib
patching script interpreter paths in /nix/store/lgb8cqr51kv381qw5hg41194qiz7q67a-libsecret-0.18.5-dev
checking for references to /build in /nix/store/lgb8cqr51kv381qw5hg41194qiz7q67a-libsecret-0.18.5-dev...
cannot build derivation '/nix/store/6i5897xw23na9sw6xwnbdzvkgvh69l46-pinentry-1.1.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/zmf6qnjnigr1s6lkjjkdfqz7ma2wsr7r-gnupg-2.2.9.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/d3vq76dhd50bi18vsfv2faykrz9fd5x1-pan-0.145.drv': 5 dependencies couldn't be built
error: build of '/nix/store/2x9lj3vv963254cz0y9q4zd0wsziibv7-modem-manager-1.7.990.drv', '/nix/store/4cwwmd6dqrwp0sk8z2l6zx9702d7jhiq-gnome-keyring-3.28.2.drv', '/nix/store/d3vq76dhd50bi18vsfv2faykrz9fd5x1-pan-0.145.drv', '/nix/store/s1rph83i4bp50jbx6ar6wkxcaj6q8vys-gnome-desktop-3.28.2.drv', '/nix/store/zkrf58hc8p1f95jy68sxnmxgap1dzdfy-xfce4-settings-4.12.1.drv' failed
```
