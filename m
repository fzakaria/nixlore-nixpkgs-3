From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitcoin: 0.15.1 -> 0.16.0
Date: Wed, 28 Feb 2018 20:33:54 +0000
Message-ID: <36121.c369373412@nixpkgs.nixlore.dev>
In-Reply-To: <36121@nixpkgs.nixlore.dev>
References: <36121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36121#issuecomment-369373412
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36121&attempt_id=c7c8e063-66ab-4341-9ca6-78e3b8a6c1dc)

Partial log (click to expand)
```
gcc gen_context.o -o gen_context
./gen_context
  CC       src/libsecp256k1_la-secp256k1.lo
  CCLD     libsecp256k1.la
/nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/ar: `u' modifier ignored since `D' is the default (see `U')
make[3]: Leaving directory '/build/bitcoin-0.16.0/src/secp256k1'
  CXXLD    libbitcoinconsensus.la
  CXX      bitcoind-bitcoind.o
building of '/nix/store/6ylmqf9qn4r1gzdi8lk4411qbn3vgjg4-bitcoin-0.16.0.drv' timed out after 3600 seconds
[31;1merror:[0m build of '/nix/store/6ylmqf9qn4r1gzdi8lk4411qbn3vgjg4-bitcoin-0.16.0.drv' failed
```
