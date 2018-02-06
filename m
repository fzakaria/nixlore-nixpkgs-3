From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocksdb: 5.1.2 to 5.10.2
Date: Tue, 06 Feb 2018 19:27:06 +0000
Message-ID: <34662.c363536738@nixpkgs.nixlore.dev>
In-Reply-To: <34662@nixpkgs.nixlore.dev>
References: <34662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34662#issuecomment-363536738
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34662&attempt_id=fd9cc4a4-5abb-4ec8-aaa0-fe6b8977960a)

Partial log (click to expand)
```
WITH_JEMALLOC_FLAG=1
LUA_PATH=
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/vcvg781fsj3xsqn34rm1rci1p63isr81-rocksdb-5.10.2
shrinking /nix/store/vcvg781fsj3xsqn34rm1rci1p63isr81-rocksdb-5.10.2/lib/librocksdb.so.5.10.2
strip is /nix/store/5qj61lcvzlap87rf6blvf8p577d482bv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/vcvg781fsj3xsqn34rm1rci1p63isr81-rocksdb-5.10.2/lib 
patching script interpreter paths in /nix/store/vcvg781fsj3xsqn34rm1rci1p63isr81-rocksdb-5.10.2
checking for references to /tmp/nix-build-rocksdb-5.10.2.drv-0 in /nix/store/vcvg781fsj3xsqn34rm1rci1p63isr81-rocksdb-5.10.2...
/nix/store/vcvg781fsj3xsqn34rm1rci1p63isr81-rocksdb-5.10.2
```
