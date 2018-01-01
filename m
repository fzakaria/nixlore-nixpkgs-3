From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xmr-stak: 2.1.0 -> 2.2.0
Date: Mon, 01 Jan 2018 11:53:08 +0000
Message-ID: <33241.r86060788@nixpkgs.nixlore.dev>
In-Reply-To: <33241@nixpkgs.nixlore.dev>
References: <33241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33241#pullrequestreview-86060788
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: aarch64-linux

```
gcc: error: unrecognized command line option '-msse2'
gcc: error: unrecognized command line option '-msse2'
gcc: error: unrecognized command line option '-maes'
gcc: error: unrecognized command line option '-maes'
make[2]: *** [CMakeFiles/xmr-stak-c.dir/build.make:135: CMakeFiles/xmr-stak-c.dir/xmrstak/backend/cpu/crypto/c_keccak.c.o] Error 1
make[2]: *** [CMakeFiles/xmr-stak-c.dir/build.make:159: CMakeFiles/xmr-stak-c.dir/xmrstak/backend/cpu/crypto/c_skein.c.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:68: CMakeFiles/xmr-stak-c.dir/all] Error 2
make: *** [Makefile:130: all] Error 2
builder for '/nix/store/f7dkwn39lyq6jksijkc7nsyj396bwn80-xmr-stak-2.2.0.drv' failed with exit code 2
error: build of '/nix/store/f7dkwn39lyq6jksijkc7nsyj396bwn80-xmr-stak-2.2.0.drv' failed
```
