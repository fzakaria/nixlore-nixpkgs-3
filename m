From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python36Packages.qtawesome: 0.5.1 -> 0.5.2
Date: Sun, 18 Nov 2018 16:13:31 +0000
Message-ID: <50603.c439704403@nixpkgs.nixlore.dev>
In-Reply-To: <50603@nixpkgs.nixlore.dev>
References: <50603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50603#issuecomment-439704403
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50603&attempt_id=5813cb51-488e-4a07-b9fb-084b1eb01078)

Attempted: python36Packages.qtawesome

Partial log (click to expand)
```
/tmp/nix-build-python3.6-pyside-1.2.4.drv-0/PySide-1.2.4/plugins/customwidget.h:27:10: fatal error: 'QtDesigner/QtDesigner' file not found
#include <QtDesigner/QtDesigner>
         ^~~~~~~~~~~~~~~~~~~~~~~
2 warnings and 1 error generated.
make[2]: *** [plugins/CMakeFiles/uiplugin.dir/build.make:73: plugins/CMakeFiles/uiplugin.dir/customwidgets.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:210: plugins/CMakeFiles/uiplugin.dir/all] Error 2
make: *** [Makefile:141: all] Error 2
builder for '/nix/store/4w1d2ijxbiswxylmzrj4w58v3xil4vpc-python3.6-pyside-1.2.4.drv' failed with exit code 2
cannot build derivation '/nix/store/izjn3r8a166xcjdd25z4xc9a0iz4a8lv-python3.6-QtAwesome-0.5.2.drv': 1 dependencies couldn't be built
error: build of '/nix/store/izjn3r8a166xcjdd25z4xc9a0iz4a8lv-python3.6-QtAwesome-0.5.2.drv' failed
```
