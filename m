From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] glibc: don't use bootstrap libgcc_s
Date: Fri, 02 Nov 2018 09:10:40 +0000
Message-ID: <36948.c435316148@nixpkgs.nixlore.dev>
In-Reply-To: <36948@nixpkgs.nixlore.dev>
References: <36948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36948#issuecomment-435316148
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36948&attempt_id=1e1c5252-a6be-4720-a032-bfb1e123961e)

Attempted: pkgsi686Linux.dejagnu

Partial log (click to expand)
```
copying path '/nix/store/j566kypswj02xsv5mas0i84hdwz01gm6-patchelf-0.9' from 'https://cache.nixos.org'...
copying path '/nix/store/c1c89krxy60ba0v7y6d40zhkv5bdgsri-paxctl-0.9' from 'https://cache.nixos.org'...
copying path '/nix/store/8ir1cbiqgg8g5n60hcx10zcpw60is06z-perl-5.28.0' from 'https://cache.nixos.org'...
copying path '/nix/store/858i1ji39dqzawm4w6byw4cirfp90z3n-zlib-1.2.11' from 'https://cache.nixos.org'...
copying path '/nix/store/jdaazj4akbrvch36ph5zw9in2pk0bmg0-bison-3.1' from 'https://cache.nixos.org'...
copying path '/nix/store/238m5cy2ahxx4j5zawx98ykgxcv52p95-binutils-2.30' from 'https://cache.nixos.org'...
copying path '/nix/store/5kn286sai38qfgwn2cmd89fkinb23y8q-binutils-wrapper-2.30' from 'https://cache.nixos.org'...
copying path '/nix/store/yfx0d30vihr85l335l0y98izpvzc0xhz-bootstrap-stage2-gcc-wrapper' from 'https://cache.nixos.org'...
copying path '/nix/store/2vjfknwnzpqsp1dld5f7wirx30j1gxn9-bootstrap-stage2-stdenv-linux' from 'https://cache.nixos.org'...
error: a 'i686-linux' is required to build '/nix/store/gy8l79r0r5np5l2ha1x110mhcls5z5d1-linux-headers-4.18.3.drv', but I am a 'aarch64-linux'
```
