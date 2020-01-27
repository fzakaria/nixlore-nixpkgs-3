From: "tex" <tex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tigervnc fails to compile
Date: Mon, 27 Jan 2020 19:17:22 +0000
Message-ID: <78627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78627
X-GitHub-Login: tex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
ixos-upgrade-start[2034]: building '/nix/store/hz0m1vx241ad7jmpr6622z0g7wa73yww-nixos-manual.desktop.drv'...
ixos-upgrade-start[2034]: builder for '/nix/store/0l4663xbxbm2fa1sh26rbmmgcdj7gdzn-tigervnc-1.10.1.drv' failed with exit code 2; last 1>
ixos-upgrade-start[2034]:     CC       Xvnc-stubs.o
ixos-upgrade-start[2034]:     CXXLD    Xvnc
ixos-upgrade-start[2034]:   /nix/store/x5m45fcnky99r0k41kmdwmjb7zw5k4z4-binutils-2.31.1/bin/ld: ../../os/.libs/libos.a(inputthread.o): >
ixos-upgrade-start[2034]:   /build/source/unix/xserver/os/inputthread.c:321: undefined reference to `ddxInputThreadInit'
ixos-upgrade-start[2034]:   collect2: error: ld returned 1 exit status
ixos-upgrade-start[2034]:   make[2]: *** [Makefile:846: Xvnc] Error 1
ixos-upgrade-start[2034]:   make[2]: Leaving directory '/build/source/unix/xserver/hw/vnc'
ixos-upgrade-start[2034]:   make[1]: *** [Makefile:624: all-recursive] Error 1
ixos-upgrade-start[2034]:   make[1]: Leaving directory '/build/source/unix/xserver/hw'
ixos-upgrade-start[2034]:   make: *** [Makefile:824: all-recursive] Error 1
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/78627
