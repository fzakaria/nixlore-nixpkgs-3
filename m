From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-linuxbrowser: 0.4.0 -> 0.5.0
Date: Wed, 08 Aug 2018 23:20:59 +0000
Message-ID: <44734.c411584784@nixpkgs.nixlore.dev>
In-Reply-To: <44734@nixpkgs.nixlore.dev>
References: <44734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44734#issuecomment-411584784
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44734&attempt_id=17a27235-b2bf-40ba-af03-afd8f8425c05)

Attempted: obs-linuxbrowser

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/dvlnjz7kdicfvvw18yvqf0y44a03cb3r-qtsvg-5.11.1-bin
checking for references to /build in /nix/store/dvlnjz7kdicfvvw18yvqf0y44a03cb3r-qtsvg-5.11.1-bin...
postPatchMkspecs
fixQtModulePaths: Fixing module paths in `/nix/store/nljjsxad9n5lfcjwzd01hj5zs9sn4szp-qtsvg-5.11.1-dev/mkspecs/modules/qt_lib_svg_private.pri'...
fixQtModulePaths: Fixing module paths in `/nix/store/nljjsxad9n5lfcjwzd01hj5zs9sn4szp-qtsvg-5.11.1-dev/mkspecs/modules/qt_lib_svg.pri'...
postPatchMkspecs
cannot build derivation '/nix/store/i0s1i2dk4jcknwcj78pp7lw8sgdq295k-vlc-3.0.3.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/fzfhrvhs0fyfn8wy20srnipl7m4rclil-obs-studio-21.1.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/05ai5ak28zfp67nshyxhv4lqddjs5f7q-obs-linuxbrowser-0.5.0.drv': 2 dependencies couldn't be built
error: build of '/nix/store/05ai5ak28zfp67nshyxhv4lqddjs5f7q-obs-linuxbrowser-0.5.0.drv' failed
```
