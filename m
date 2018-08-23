From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] distrho: unstable-2018-01-01 -> 2018-04-16
Date: Thu, 23 Aug 2018 23:12:05 +0000
Message-ID: <45522.c415601970@nixpkgs.nixlore.dev>
In-Reply-To: <45522@nixpkgs.nixlore.dev>
References: <45522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45522#issuecomment-415601970
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45522&attempt_id=772055a9-f2a2-4454-9863-424d123a8db7)

Attempted: distrho

Partial log (click to expand)
```
g++: error: unrecognized command line option '-msse'; did you mean '-fdse'?
g++: error: unrecognized command line option '-msse2'
make[3]: *** [drowaudio.make:87: intermediate/Release/dRowAudio.o] Error 1
make[2]: *** [Makefile:22: drowaudio] Error 2
make[2]: Leaving directory '/build/source/libs/drowaudio/build-drowaudio'
make[1]: *** [Makefile:4: all] Error 2
make[1]: Leaving directory '/build/source/libs/drowaudio'
make: *** [Makefile:104: lv2] Error 2
builder for '/nix/store/pcw04dlmjbr53ggc0xvp7g5ghyj4l5k1-distrho-ports-2018-04-16.drv' failed with exit code 2
error: build of '/nix/store/pcw04dlmjbr53ggc0xvp7g5ghyj4l5k1-distrho-ports-2018-04-16.drv' failed
```
