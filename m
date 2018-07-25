From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libgcc: Init at 7.3.0
Date: Wed, 25 Jul 2018 06:14:55 +0000
Message-ID: <44069.c407645243@nixpkgs.nixlore.dev>
In-Reply-To: <44069@nixpkgs.nixlore.dev>
References: <44069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44069#issuecomment-407645243
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44069&attempt_id=882ad6b4-3821-4d98-b133-cfbb9eef185c)

Attempted: libgcc, libstdcxx5

Partial log (click to expand)
```
collect2: ld returned 1 exit status
make[3]: *** [Makefile:309: abi_check] Error 1
make[3]: Leaving directory '/build/build/x86_64-unknown-linux-gnu/libstdc++-v3/testsuite'
make[2]: *** [Makefile:287: all-recursive] Error 1
make[2]: Leaving directory '/build/build/x86_64-unknown-linux-gnu/libstdc++-v3'
make[1]: *** [Makefile:418: all-recursive-am] Error 2
make[1]: Leaving directory '/build/build/x86_64-unknown-linux-gnu/libstdc++-v3'
make: *** [Makefile:1456: all-target-libstdc++-v3] Error 2
builder for '/nix/store/iyrpsk0chsg8jzrf6q6s2gp3l52f7gkg-libstdc++5-3.3.6.drv' failed with exit code 2
error: build of '/nix/store/iyrpsk0chsg8jzrf6q6s2gp3l52f7gkg-libstdc++5-3.3.6.drv' failed
```
