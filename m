From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rocksdb: use jemalloc 4.5.0
Date: Mon, 16 Apr 2018 12:47:19 +0000
Message-ID: <38995.c381587102@nixpkgs.nixlore.dev>
In-Reply-To: <38995@nixpkgs.nixlore.dev>
References: <38995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38995#issuecomment-381587102
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38995&attempt_id=cf3f5bad-b3ca-476d-9c56-5f99161ab31e)

Attempted: jemalloc450, jemalloc, rocksdb

Partial log (click to expand)
```
/nix/store/v60zzcyql2kkcnbkqjxp5w745ky7x9xp-rocksdb-5.10.3/lib/librocksdb.5.10.3.dylib: fixing dylib
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/gg4pnardgffmsa4dc1nbbddda40wmcd0-rocksdb-5.10.3-static/lib
patching script interpreter paths in /nix/store/gg4pnardgffmsa4dc1nbbddda40wmcd0-rocksdb-5.10.3-static
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/kaq94dp5f4hvkvbg27vybrkvnmxspczg-rocksdb-5.10.3-bin/bin
patching script interpreter paths in /nix/store/kaq94dp5f4hvkvbg27vybrkvnmxspczg-rocksdb-5.10.3-bin
/nix/store/2i7fmykj7x39qfmfvfzc7h1p1wkw1va7-jemalloc-4.5.0
/nix/store/dd4ck2szibc8pawm8gw19hld96y7hv2f-jemalloc-5.0.1
/nix/store/xmn9zdlcylk1mcm6vks5kn0bsylaah4k-rocksdb-5.10.3-dev
```
