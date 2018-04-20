From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xmr-stak: 2.3.0 -> 2.4.3
Date: Fri, 20 Apr 2018 05:17:40 +0000
Message-ID: <39186.c382979699@nixpkgs.nixlore.dev>
In-Reply-To: <39186@nixpkgs.nixlore.dev>
References: <39186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39186#issuecomment-382979699
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39186&attempt_id=f1e810c6-8249-4097-8089-3dd7dc058b47)

Attempted: xmr-stak

Partial log (click to expand)
```
make[2]: *** [CMakeFiles/xmr-stak-c.dir/build.make:111: CMakeFiles/xmr-stak-c.dir/xmrstak/backend/cpu/crypto/c_jh.c.o] Error 1
gcc: error: unrecognized command line option '-msse2'
gcc: error: unrecognized command line option '-maes'
make[2]: *** [CMakeFiles/xmr-stak-c.dir/build.make:159: CMakeFiles/xmr-stak-c.dir/xmrstak/backend/cpu/crypto/c_skein.c.o] Error 1
make[2]: *** [CMakeFiles/xmr-stak-c.dir/build.make:87: CMakeFiles/xmr-stak-c.dir/xmrstak/backend/cpu/crypto/c_groestl.c.o] Error 1
make[2]: *** [CMakeFiles/xmr-stak-c.dir/build.make:135: CMakeFiles/xmr-stak-c.dir/xmrstak/backend/cpu/crypto/c_keccak.c.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:68: CMakeFiles/xmr-stak-c.dir/all] Error 2
make: *** [Makefile:130: all] Error 2
builder for '/nix/store/9xqm9a0kp90a1ql7vx7b94zi0hz6bx9n-xmr-stak-2.4.3.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/9xqm9a0kp90a1ql7vx7b94zi0hz6bx9n-xmr-stak-2.4.3.drv' failed
```
