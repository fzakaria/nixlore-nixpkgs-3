From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zopfli: 1.0.1 -> 1.0.2
Date: Wed, 08 Aug 2018 21:38:48 +0000
Message-ID: <44769.c411561072@nixpkgs.nixlore.dev>
In-Reply-To: <44769@nixpkgs.nixlore.dev>
References: <44769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44769#issuecomment-411561072
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44769&attempt_id=4abf4cfc-1ca0-466f-9543-2c5bc96b8b0a)

Attempted: zopfli

Partial log (click to expand)
```
Scanning dependencies of target zopfli
[ 95%] Building C object CMakeFiles/zopfli.dir/src/zopfli/zopfli_bin.c.o
[100%] Linking C executable zopfli
[100%] Built target zopfli
installing
post-installation fixup
strip is /nix/store/qfxcr8c4fg7lkybrny9n2sb77bmippdx-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/vypq57q8nhg7nn62d9jhj5ybylpbfqpa-zopfli-1.0.2/lib  /nix/store/vypq57q8nhg7nn62d9jhj5ybylpbfqpa-zopfli-1.0.2/bin
patching script interpreter paths in /nix/store/vypq57q8nhg7nn62d9jhj5ybylpbfqpa-zopfli-1.0.2
/nix/store/vypq57q8nhg7nn62d9jhj5ybylpbfqpa-zopfli-1.0.2
```
