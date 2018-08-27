From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] [staging]: texlive: 2017 -> 2018
Date: Mon, 27 Aug 2018 14:10:40 +0000
Message-ID: <45432.c416239582@nixpkgs.nixlore.dev>
In-Reply-To: <45432@nixpkgs.nixlore.dev>
References: <45432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45432#issuecomment-416239582
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45432&attempt_id=069825be-a598-4963-85f2-83ae3e2e26e1)

Attempted: texlive.combined.scheme-basic

Partial log (click to expand)
```
         ^~~~~~~
1 error generated.
make[2]: *** [Makefile:7258: luatexdir/luasocket/src/liblua53socket_a-auxiliar.o] Error 1
make[2]: Leaving directory '/private/tmp/nix-build-texlive-core-big.bin-2018.drv-0/texlive-20180414-source/WorkDir/texk/web2c'
make[1]: *** [Makefile:16136: all-recursive] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-texlive-core-big.bin-2018.drv-0/texlive-20180414-source/WorkDir/texk/web2c'
make: *** [Makefile:4121: all] Error 2
builder for '/nix/store/9nwsv1s82gbsgjfxqlv5rdqgwbdg7by1-texlive-core-big.bin-2018.drv' failed with exit code 2
cannot build derivation '/nix/store/6d6lpyhy227prlm5jdmxj5xi6hjs9r7b-texlive-combined-basic-2018.drv': 1 dependencies couldn't be built
error: build of '/nix/store/6d6lpyhy227prlm5jdmxj5xi6hjs9r7b-texlive-combined-basic-2018.drv' failed
```
