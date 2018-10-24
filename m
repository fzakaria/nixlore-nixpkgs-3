From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.qtawesome: 0.4.4 -> 0.5.1
Date: Wed, 24 Oct 2018 08:23:11 +0000
Message-ID: <48964.c432560432@nixpkgs.nixlore.dev>
In-Reply-To: <48964@nixpkgs.nixlore.dev>
References: <48964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48964#issuecomment-432560432
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48964&attempt_id=e06b40af-5442-4e78-bf75-c7016543eb07)

Attempted: python36Packages.qtawesome

Partial log (click to expand)
```
make[2]: Entering directory '/private/tmp/nix-build-qt-4.8.7.drv-0/qt-everywhere-opensource-src-4.8.7/src/3rdparty/webkit/Source/WebKit/qt'
make -f Makefile.WebKit.QtWebKit.Release
make[3]: Entering directory '/private/tmp/nix-build-qt-4.8.7.drv-0/qt-everywhere-opensource-src-4.8.7/src/3rdparty/webkit/Source/WebKit/qt'
building of '/nix/store/slkmqyxhbs9qycfvj6p123vbjka2bxyd-qt-4.8.7.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/wb6qij2daw8mk8nciisny9kff1jyvds5-pyside-apiextractor-0.10.10.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/vbqb3iigs46ingvik7n923h519zm914f-pyside-generatorrunner-0.6.16.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/1axpvgn68015l02f9g2z0j3rdxz4vcmw-python3.6-pyside-shiboken-1.2.4.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/bc9fcqqzlzba036pmj118knfic840qrd-python3.6-pyside-1.2.4.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/cc2ysp8hmmqd0x54zl220w9wll1maq2y-python3.6-QtAwesome-0.5.1.drv': 1 dependencies couldn't be built
error: build of '/nix/store/cc2ysp8hmmqd0x54zl220w9wll1maq2y-python3.6-QtAwesome-0.5.1.drv' failed
```
