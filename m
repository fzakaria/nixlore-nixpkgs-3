From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] live555: 2018.02.28 -> 2018.07.07
Date: Sun, 15 Jul 2018 22:39:30 +0000
Message-ID: <43586.c405123754@nixpkgs.nixlore.dev>
In-Reply-To: <43586@nixpkgs.nixlore.dev>
References: <43586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43586#issuecomment-405123754
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43586&attempt_id=56e643bf-d8b4-4147-9ef7-ebef58afe2fb)

Attempted: live555

Partial log (click to expand)
```
build flags: SHELL=/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/bash
cd liveMedia ; make
make[1]: Entering directory '/build/live/liveMedia'
c++ -c -Iinclude -I../UsageEnvironment/include -I../groupsock/include -m64  -fPIC -I. -O2 -DSOCKLEN_T=socklen_t -D_LARGEFILE_SOURCE=1 -D_FILE_OFFSET_BITS=64 -Wall -DBSD=1 Media.cpp
g++: error: unrecognized command line option '-m64'
make[1]: *** [Makefile:32: Media.o] Error 1
make[1]: Leaving directory '/build/live/liveMedia'
make: *** [Makefile:33: all] Error 2
builder for '/nix/store/q5xvyly667dkaycw7dx43hvfcram5wn5-live555-2018.07.07.drv' failed with exit code 2
error: build of '/nix/store/q5xvyly667dkaycw7dx43hvfcram5wn5-live555-2018.07.07.drv' failed
```
