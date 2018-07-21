From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xmr-stak: 2.4.5 -> 2.4.7
Date: Sat, 21 Jul 2018 15:19:12 +0000
Message-ID: <43895.c406803319@nixpkgs.nixlore.dev>
In-Reply-To: <43895@nixpkgs.nixlore.dev>
References: <43895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43895#issuecomment-406803319
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43895&attempt_id=66fa10f9-1893-450b-9e2d-d8726dcf7279)

Attempted: xmr-stak

Partial log (click to expand)
```
make[2]: *** [CMakeFiles/xmr-stak-c.dir/build.make:63: CMakeFiles/xmr-stak-c.dir/xmrstak/backend/cpu/crypto/c_blake256.c.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[2]: *** [CMakeFiles/xmr-stak-c.dir/build.make:76: CMakeFiles/xmr-stak-c.dir/xmrstak/backend/cpu/crypto/c_groestl.c.o] Error 1
make[2]: *** [CMakeFiles/xmr-stak-c.dir/build.make:89: CMakeFiles/xmr-stak-c.dir/xmrstak/backend/cpu/crypto/c_jh.c.o] Error 1
make[2]: *** [CMakeFiles/xmr-stak-c.dir/build.make:102: CMakeFiles/xmr-stak-c.dir/xmrstak/backend/cpu/crypto/c_keccak.c.o] Error 1
make[2]: *** [CMakeFiles/xmr-stak-c.dir/build.make:115: CMakeFiles/xmr-stak-c.dir/xmrstak/backend/cpu/crypto/c_skein.c.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:68: CMakeFiles/xmr-stak-c.dir/all] Error 2
make: *** [Makefile:130: all] Error 2
builder for '/nix/store/k6n0fwb9zhy59cpy22ish9gb71r8h2v0-xmr-stak-2.4.7.drv' failed with exit code 2
error: build of '/nix/store/k6n0fwb9zhy59cpy22ish9gb71r8h2v0-xmr-stak-2.4.7.drv' failed
```
