From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] secp256k1: 2016-11-27 -> 2017-12-18
Date: Tue, 20 Feb 2018 19:13:48 +0000
Message-ID: <32919.c367086318@nixpkgs.nixlore.dev>
In-Reply-To: <32919@nixpkgs.nixlore.dev>
References: <32919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32919#issuecomment-367086318
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.32919&attempt_id=84c7359b-2e70-4586-a8a1-48cde51f51f8)

Partial log (click to expand)
```
 /nix/store/5wxjmr5ahlnk2ljkhv5fia1w46qv8ajp-coreutils-8.29/bin/mkdir -p '/nix/store/z8ajlibpbcgvj3clbpx86y950crh9c0s-secp256k1-2017-12-18/include'
 /nix/store/5wxjmr5ahlnk2ljkhv5fia1w46qv8ajp-coreutils-8.29/bin/install -c -m 644 include/secp256k1.h include/secp256k1_recovery.h '/nix/store/z8ajlibpbcgvj3clbpx86y950crh9c0s-secp256k1-2017-12-18/include'
 /nix/store/5wxjmr5ahlnk2ljkhv5fia1w46qv8ajp-coreutils-8.29/bin/mkdir -p '/nix/store/z8ajlibpbcgvj3clbpx86y950crh9c0s-secp256k1-2017-12-18/lib/pkgconfig'
 /nix/store/5wxjmr5ahlnk2ljkhv5fia1w46qv8ajp-coreutils-8.29/bin/install -c -m 644 libsecp256k1.pc '/nix/store/z8ajlibpbcgvj3clbpx86y950crh9c0s-secp256k1-2017-12-18/lib/pkgconfig'
make[1]: Leaving directory '/private/tmp/nix-build-secp256k1-2017-12-18.drv-0/source'
post-installation fixup
strip is /nix/store/v8ifq0hapblpr2z0hx4wvwg02w4aczqy-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/z8ajlibpbcgvj3clbpx86y950crh9c0s-secp256k1-2017-12-18/lib
patching script interpreter paths in /nix/store/z8ajlibpbcgvj3clbpx86y950crh9c0s-secp256k1-2017-12-18
/nix/store/z8ajlibpbcgvj3clbpx86y950crh9c0s-secp256k1-2017-12-18
```
