From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Nethack cross
Date: Thu, 20 Sep 2018 17:50:20 +0000
Message-ID: <47023.c423274384@nixpkgs.nixlore.dev>
In-Reply-To: <47023@nixpkgs.nixlore.dev>
References: <47023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47023#issuecomment-423274384
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47023&attempt_id=02263cf7-8d7e-40f4-982c-e6f87a6315da)

Attempted: nethack-qt

Partial log (click to expand)
```
[CC] ../sys/share/unixtty.c
[CC] ../sys/unix/unixunix.c
[CC] ../sys/unix/unixres.c
[CXX] ../win/Qt4/qt4bind.cpp
/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/bash: g++: command not found
make[1]: *** [Makefile:886: qt4bind.o] Error 127
make[1]: Leaving directory '/private/tmp/nix-build-nethack-qt-3.6.1.drv-0/nethack-3.6.1/src'
make: *** [Makefile:155: nethack] Error 2
builder for '/nix/store/y393i5nznyipkr0g08hzs18gdkf5psai-nethack-qt-3.6.1.drv' failed with exit code 2
error: build of '/nix/store/y393i5nznyipkr0g08hzs18gdkf5psai-nethack-qt-3.6.1.drv' failed
```
