From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] twemoji-color-font: 1.3 -> 1.4
Date: Wed, 15 Aug 2018 13:05:41 +0000
Message-ID: <45065.c413191417@nixpkgs.nixlore.dev>
In-Reply-To: <45065@nixpkgs.nixlore.dev>
References: <45065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45065#issuecomment-413191417
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45065&attempt_id=d3bdabd4-4b60-4521-a1f7-a956bf867cc3)

Attempted: twemoji-color-font

Partial log (click to expand)
```
cp assets/twemoji-svg/1f50f.svg build/staging/1f50f.svg
inkscape -w 1000 -h 1000 -z -e /dev/shm/1f50f.png build/staging/1f50f.svg
2018-08-15 13:05:40.864 inkscape[28386:49043176] *** WARNING: Method userSpaceScaleFactor in class NSView is deprecated on 10.7 and later. It should not be used in new applications. Use convertRectToBacking: instead.

** (inkscape:28386): WARNING **: 13:05:41.141: File path "/dev/shm/1f50f.png" includes directory that doesn't exist.

make: *** [Makefile:107: build/svg-bw/1f50f.svg] Error 1
rm build/staging/1f50f.svg
builder for '/nix/store/rxs1ybx6f5mn1g6r6zqdcgrqjmlcgjfx-twemoji-color-font-1.4.drv' failed with exit code 2
error: build of '/nix/store/rxs1ybx6f5mn1g6r6zqdcgrqjmlcgjfx-twemoji-color-font-1.4.drv' failed
```
