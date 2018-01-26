From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] distrho: 2017-10-10 -> 2018-01-01
Date: Fri, 26 Jan 2018 21:26:56 +0000
Message-ID: <34298.r91974145@nixpkgs.nixlore.dev>
In-Reply-To: <34298@nixpkgs.nixlore.dev>
References: <34298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34298#pullrequestreview-91974145
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: aarch64-linux

```
g++: error: unrecognized command line option '-msse'; did you mean '-fdse'?
g++: error: unrecognized command line option '-msse2'
make[3]: *** [drowaudio.make:87: intermediate/Release/dRowAudio.o] Error 1
make[2]: *** [Makefile:22: drowaudio] Error 2
make[2]: Leaving directory '/build/source/libs/drowaudio/build-drowaudio'
make[1]: *** [Makefile:4: all] Error 2
make[1]: Leaving directory '/build/source/libs/drowaudio'
make: *** [Makefile:98: lv2] Error 2
builder for '/nix/store/3v624krxb818bayr3vj7w1rma8sybf5r-distrho-ports-unstable-2018-01-01.drv' failed with exit code 2
error: build of '/nix/store/3v624krxb818bayr3vj7w1rma8sybf5r-distrho-ports-unstable-2018-01-01.drv' failed
```
