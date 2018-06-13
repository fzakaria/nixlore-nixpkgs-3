From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xmr-stak: 2.4.4 -> 2.4.5
Date: Wed, 13 Jun 2018 18:30:00 +0000
Message-ID: <41941.c397039760@nixpkgs.nixlore.dev>
In-Reply-To: <41941@nixpkgs.nixlore.dev>
References: <41941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41941#issuecomment-397039760
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41941&attempt_id=dfde4e7e-9714-4c4f-a64f-b8e7491369fc)

Attempted: xmr-stak

Partial log (click to expand)
```
make[2]: *** [CMakeFiles/xmr-stak-c.dir/build.make:115: CMakeFiles/xmr-stak-c.dir/xmrstak/backend/cpu/crypto/c_skein.c.o] Error 1
gcc: error: unrecognized command line option '-maes'
gcc: error: unrecognized command line option '-maes'
make[2]: *** [CMakeFiles/xmr-stak-c.dir/build.make:76: CMakeFiles/xmr-stak-c.dir/xmrstak/backend/cpu/crypto/c_groestl.c.o] Error 1
make[2]: *** [CMakeFiles/xmr-stak-c.dir/build.make:89: CMakeFiles/xmr-stak-c.dir/xmrstak/backend/cpu/crypto/c_jh.c.o] Error 1
make[2]: *** [CMakeFiles/xmr-stak-c.dir/build.make:102: CMakeFiles/xmr-stak-c.dir/xmrstak/backend/cpu/crypto/c_keccak.c.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:68: CMakeFiles/xmr-stak-c.dir/all] Error 2
make: *** [Makefile:130: all] Error 2
builder for '/nix/store/qx7rqszqfzf4iksmb33gajc87dl6sx9d-xmr-stak-2.4.5.drv' failed with exit code 2
error: build of '/nix/store/qx7rqszqfzf4iksmb33gajc87dl6sx9d-xmr-stak-2.4.5.drv' failed
```
