From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] z3: 4.7.1 -> 4.8.1
Date: Tue, 16 Oct 2018 17:54:15 +0000
Message-ID: <48579.c430334653@nixpkgs.nixlore.dev>
In-Reply-To: <48579@nixpkgs.nixlore.dev>
References: <48579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48579#issuecomment-430334653
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48579&attempt_id=25d030a6-7222-4296-bce9-de7da7b28596)

Attempted: z3

Partial log (click to expand)
```
src/api/dll/mem_initializer.cpp
src/shell/mem_initializer.cpp
../src/util/mpz.cpp:33:10: fatal error: immintrin.h: No such file or directory
 #include <immintrin.h>
          ^~~~~~~~~~~~~
compilation terminated.
make: *** [Makefile:182: util/mpz.o] Error 1
make: *** Waiting for unfinished jobs....
builder for '/nix/store/i9xm40l55m1aplrp82ccndr6mfp0bwsr-z3-4.8.1.drv' failed with exit code 2
error: build of '/nix/store/i9xm40l55m1aplrp82ccndr6mfp0bwsr-z3-4.8.1.drv' failed
```
