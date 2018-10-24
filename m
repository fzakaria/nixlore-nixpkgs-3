From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arrow-cpp: fix for zstd 1.3.6+
Date: Wed, 24 Oct 2018 00:17:32 +0000
Message-ID: <48928.c432466985@nixpkgs.nixlore.dev>
In-Reply-To: <48928@nixpkgs.nixlore.dev>
References: <48928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48928#issuecomment-432466985
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48928&attempt_id=53e94446-3dbd-41f0-9870-07a0fc146932)

Attempted: arrow-cpp, python2Packages.pyarrow, python3Packages.pyarrow

Partial log (click to expand)
```
Moving generated C++ source _parquet.cpp to build path /build/apache-arrow-0.11.0/python/pyarrow/_parquet.cpp
Moving built C-extension release/_parquet.cpython-36m-x86_64-linux-gnu.so to build path /build/apache-arrow-0.11.0/python/pyarrow/_parquet.cpython-36m-x86_64-linux-gnu.so
release/_orc.cpython-36m-x86_64-linux-gnu.so
Cython module _orc failure permitted
release/_plasma.cpython-36m-x86_64-linux-gnu.so
Cython module _plasma failure permitted
pytestcachePhase
/nix/store/jwmryl6i1qrksnizml0jx7ldxxy59j17-arrow-cpp-0.11.0
/nix/store/xm2qlasz4gl2y0bn0m0rzbd4v0qri2am-python2.7-pyarrow-0.11.0
/nix/store/zz6cs2cnnfyw452qqrkcppkvcvp45446-python3.6-pyarrow-0.11.0
```
