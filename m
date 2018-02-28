From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] keepassxc: 2.2.4 -> 2.3.0
Date: Wed, 28 Feb 2018 18:02:26 +0000
Message-ID: <36133.c369327456@nixpkgs.nixlore.dev>
In-Reply-To: <36133@nixpkgs.nixlore.dev>
References: <36133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36133#issuecomment-369327456
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36133&attempt_id=1360ea8c-80a2-47c5-b19e-2945b57ffac4)

Partial log (click to expand)
```
                                                                              ^              ~~~~~~~~~~~~~~~~~
/nix/store/9avjr40zgds5rycm2ndw9imrfpkb3vga-CF-osx-10.10.5-private/Library/Frameworks/CoreFoundation.framework/Headers/CFUserNotification.h:123:78: error: use of old-style cast [-Werror,-Wold-style-cast]
CF_INLINE CFOptionFlags CFUserNotificationPopUpSelection(CFIndex n) {return ((CFOptionFlags)(n << 24));}
                                                                             ^              ~~~~~~~~~
11 errors generated.
make[2]: *** [src/CMakeFiles/keepassx_core.dir/build.make:519: src/CMakeFiles/keepassx_core.dir/core/ScreenLockListenerPrivate.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:197: src/CMakeFiles/keepassx_core.dir/all] Error 2
make: *** [Makefile:163: all] Error 2
builder for '/nix/store/y84iiclw5a954g9pqb101fj1a12cfh4f-keepassxc-2.3.0.drv' failed with exit code 2
error: build of '/nix/store/y84iiclw5a954g9pqb101fj1a12cfh4f-keepassxc-2.3.0.drv' failed
```
