From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deepin-image-viewer: init at 1.2.23
Date: Tue, 11 Sep 2018 13:16:39 +0000
Message-ID: <46463.c420270602@nixpkgs.nixlore.dev>
In-Reply-To: <46463@nixpkgs.nixlore.dev>
References: <46463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46463#issuecomment-420270602
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46463&attempt_id=ffc1aa6d-553e-43b4-b40e-5e44ed141d08)

Attempted: freeimage

Partial log (click to expand)
```
error: libtool: can't open file: Source/LibJXR/jxrgluelib/JXRGlue.o-x86_64 (No such file or directory)
error: libtool: can't open file: Source/LibJXR/jxrgluelib/JXRGlueJxr.o-x86_64 (No such file or directory)
error: libtool: can't open file: Source/LibJXR/jxrgluelib/JXRGluePFC.o-x86_64 (No such file or directory)
error: libtool: can't open file: Source/LibJXR/jxrgluelib/JXRMeta.o-x86_64 (No such file or directory)
error: libtool: can't open file: Source/LibJXR/image/sys/perfTimerANSI.o-x86_64 (No such file or directory)
make[1]: *** [Makefile.osx:85: libfreeimage.a-x86_64] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-freeimage-3.18.0.drv-0/FreeImage'
make: *** [Makefile:21: default] Error 2
builder for '/nix/store/vyv8hwb6fb4a262qgdwrhbg28gxp7zr9-freeimage-3.18.0.drv' failed with exit code 2
error: build of '/nix/store/vyv8hwb6fb4a262qgdwrhbg28gxp7zr9-freeimage-3.18.0.drv' failed
```
