From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] secp256k1: 2016-11-27 -> 2017-12-18
Date: Tue, 20 Feb 2018 19:20:30 +0000
Message-ID: <32919.c367088535@nixpkgs.nixlore.dev>
In-Reply-To: <32919@nixpkgs.nixlore.dev>
References: <32919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32919#issuecomment-367088535
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.32919&attempt_id=e8a04db7-dc3c-4017-b662-601dd6622e54)

Partial log (click to expand)
```
 /nix/store/v9qcwraxmcv4s5v62slzkbwk9182izs9-coreutils-8.29/bin/install -c -m 644 libsecp256k1.pc '/nix/store/3p6rmlfd5ra04j1cvww4ykjwzsrmppkc-secp256k1-2017-12-18/lib/pkgconfig'
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/3p6rmlfd5ra04j1cvww4ykjwzsrmppkc-secp256k1-2017-12-18
shrinking /nix/store/3p6rmlfd5ra04j1cvww4ykjwzsrmppkc-secp256k1-2017-12-18/lib/libsecp256k1.so.0.0.0
strip is /nix/store/skd6ix5ipkyhxzq7naylj4digawakl4j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/3p6rmlfd5ra04j1cvww4ykjwzsrmppkc-secp256k1-2017-12-18/lib
patching script interpreter paths in /nix/store/3p6rmlfd5ra04j1cvww4ykjwzsrmppkc-secp256k1-2017-12-18
checking for references to /build in /nix/store/3p6rmlfd5ra04j1cvww4ykjwzsrmppkc-secp256k1-2017-12-18...
/nix/store/3p6rmlfd5ra04j1cvww4ykjwzsrmppkc-secp256k1-2017-12-18
```
