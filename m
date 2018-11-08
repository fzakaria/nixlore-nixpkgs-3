From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] rspamd: add hyperscan, drop obsoleted dependencies
Date: Thu, 08 Nov 2018 17:36:16 +0000
Message-ID: <49915.c437089238@nixpkgs.nixlore.dev>
In-Reply-To: <49915@nixpkgs.nixlore.dev>
References: <49915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49915#issuecomment-437089238
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49915&attempt_id=9eca691b-c620-4a42-a704-16a5d7431828)

Attempted: rspamd

Partial log (click to expand)
```
[ 55%] Building C object CMakeFiles/hs_exec_corei7.dir/src/nfa/limex_64.c.o
[ 55%] Building C object CMakeFiles/hs_exec_corei7.dir/src/nfa/limex_simd128.c.o
[ 55%] Building C object CMakeFiles/hs_exec_corei7.dir/src/nfa/limex_simd256.c.o
[ 55%] Building C object CMakeFiles/hs_exec_corei7.dir/src/nfa/limex_simd384.c.o
[ 55%] Building C object CMakeFiles/hs_exec_corei7.dir/src/nfa/limex_simd512.c.o
[ 56%] Building C object CMakeFiles/hs_exec_corei7.dir/src/nfa/mcclellan.c.o
[ 56%] Building C object CMakeFiles/hs_exec_corei7.dir/src/nfa/mcsheng.c.o
building of '/nix/store/5x8m26fj9z8vsrhk6rf0170x8an0pgvc-hyperscan-5.0.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/zcms8z88jmh5hiavbdhsnsbjkamb3ll5-rspamd-1.8.1.drv': 1 dependencies couldn't be built
error: build of '/nix/store/zcms8z88jmh5hiavbdhsnsbjkamb3ll5-rspamd-1.8.1.drv' failed
```
