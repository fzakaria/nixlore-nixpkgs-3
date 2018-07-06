From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] particl-core: 0.16.0.5 -> 0.16.1.0
Date: Fri, 06 Jul 2018 18:35:04 +0000
Message-ID: <43114.c403114341@nixpkgs.nixlore.dev>
In-Reply-To: <43114@nixpkgs.nixlore.dev>
References: <43114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43114#issuecomment-403114341
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43114&attempt_id=0eea8d3c-b54e-45be-b70f-37fad908f705)

Attempted: altcoins.particl-core

Partial log (click to expand)
```
gcc -I. -g -O2 -Wall -Wextra -Wno-unused-function -c src/gen_context.c -o gen_context.o
gcc gen_context.o -o gen_context
./gen_context
  CC       src/libsecp256k1_la-secp256k1.lo
  CCLD     libsecp256k1.la
/nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/ar: `u' modifier ignored since `D' is the default (see `U')
make[3]: Leaving directory '/build/particl-core-0.16.1.0/src/secp256k1'
  CC       lz4/libparticl_smsg_a-lz4.o
building of '/nix/store/7bs4rri7dzs0gcv2frv4462hwlvlgman-particl-core-0.16.1.0.drv' timed out after 3600 seconds
error: build of '/nix/store/7bs4rri7dzs0gcv2frv4462hwlvlgman-particl-core-0.16.1.0.drv' failed
```
