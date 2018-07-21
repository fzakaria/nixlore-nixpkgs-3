From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Mingw fixes
Date: Sat, 21 Jul 2018 14:58:22 +0000
Message-ID: <43890.c406802048@nixpkgs.nixlore.dev>
In-Reply-To: <43890@nixpkgs.nixlore.dev>
References: <43890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43890#issuecomment-406802048
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43890&attempt_id=732019b7-b086-4fdf-a1ad-a9a9fa8217c0)

Attempted: tests.cross.mingw32, tests.cross.mingwW64, pkgsCross.mingw32.openssl, pkgsCross.mingwW64.openssl, pkgsCross.mingw32.libxslt, pkgsCross.mingwW64.libxslt, pkgsCross.mingw32.ncurses, pkgsCross.mingwW64.ncurses, pkgsCross.mingw32.gettext, pkgsCross.mingwW64.gettext

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/jx8f380fmnrzy56ln6wnbg18lg5yv8sw-openssl-1.0.2o-x86_64-pc-mingw32-dev
shrinking RPATHs of ELF executables and libraries in /nix/store/1zm14d9b048csfbwzr3kvn61jd2zal45-openssl-1.0.2o-x86_64-pc-mingw32
x86_64-pc-mingw32-strip is /nix/store/klj0792ldam5glxjgndxp5rc0zd574yy-x86_64-pc-mingw32-binutils-2.30/bin/x86_64-pc-mingw32-strip
stripping (with command x86_64-pc-mingw32-strip and flags -S) in /nix/store/1zm14d9b048csfbwzr3kvn61jd2zal45-openssl-1.0.2o-x86_64-pc-mingw32/lib
patching script interpreter paths in /nix/store/1zm14d9b048csfbwzr3kvn61jd2zal45-openssl-1.0.2o-x86_64-pc-mingw32
shrinking RPATHs of ELF executables and libraries in /nix/store/6ph3a93brsz0hq5vlcz1j7h8ffajxgl4-openssl-1.0.2o-x86_64-pc-mingw32-man
gzipping man pages under /nix/store/6ph3a93brsz0hq5vlcz1j7h8ffajxgl4-openssl-1.0.2o-x86_64-pc-mingw32-man/share/man/
x86_64-pc-mingw32-strip is /nix/store/klj0792ldam5glxjgndxp5rc0zd574yy-x86_64-pc-mingw32-binutils-2.30/bin/x86_64-pc-mingw32-strip
patching script interpreter paths in /nix/store/6ph3a93brsz0hq5vlcz1j7h8ffajxgl4-openssl-1.0.2o-x86_64-pc-mingw32-man
error: build of '/nix/store/gn96jq5syf1ar8v4f76shh1zsndfj6ac-gettext-0.19.8.1-x86_64-pc-mingw32.drv' failed
```
