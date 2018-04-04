From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocksdb_lite: Fix
Date: Wed, 04 Apr 2018 08:10:12 +0000
Message-ID: <38415.c378517271@nixpkgs.nixlore.dev>
In-Reply-To: <38415@nixpkgs.nixlore.dev>
References: <38415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38415#issuecomment-378517271
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38415&attempt_id=33b396e7-d775-4fbf-9206-f592bf0c058c)

Attempted: rocksdb

Partial log (click to expand)
```
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/bqrq3r48ihg1n7xd1vs14wcx46r72jab-rocksdb-5.10.3/lib
patching script interpreter paths in /nix/store/bqrq3r48ihg1n7xd1vs14wcx46r72jab-rocksdb-5.10.3
checking for references to /tmp/nix-build-rocksdb-5.10.3.drv-0 in /nix/store/bqrq3r48ihg1n7xd1vs14wcx46r72jab-rocksdb-5.10.3...
shrinking RPATHs of ELF executables and libraries in /nix/store/f0ijqhq7fywhlv884v6dihdkx4jb6wpx-rocksdb-5.10.3-static
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/f0ijqhq7fywhlv884v6dihdkx4jb6wpx-rocksdb-5.10.3-static/lib
patching script interpreter paths in /nix/store/f0ijqhq7fywhlv884v6dihdkx4jb6wpx-rocksdb-5.10.3-static
checking for references to /tmp/nix-build-rocksdb-5.10.3.drv-0 in /nix/store/f0ijqhq7fywhlv884v6dihdkx4jb6wpx-rocksdb-5.10.3-static...
/nix/store/w3xbrcbrvb0127l8y983q56hyayx02h2-rocksdb-5.10.3-dev
```
