From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] Set CMAKE_SYSTEM_* for cross compiling
Date: Thu, 18 Oct 2018 19:55:06 +0000
Message-ID: <48602.c431140681@nixpkgs.nixlore.dev>
In-Reply-To: <48602@nixpkgs.nixlore.dev>
References: <48602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48602#issuecomment-431140681
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48602&attempt_id=e254e7fc-fd4e-474a-b8e0-877d1f671e32)

Attempted: boost, c-ares, curl, nghttp2, sqlite, zlib

Partial log (click to expand)
```
/nix/store/8n4x7znj07v0gn8ggc7734sc44mb542q-boost-1.67_0/lib/libboost_wave.dylib: fixing dylib
/nix/store/8n4x7znj07v0gn8ggc7734sc44mb542q-boost-1.67_0/lib/libboost_wserialization.dylib: fixing dylib
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/p4c2vqzbyqgzpmmvli792w4qv6fa20ps-boost-1.67_0-dev
/nix/store/8n4x7znj07v0gn8ggc7734sc44mb542q-boost-1.67_0
/nix/store/v0yghpanchlkix2xjd6gci3w3hppmx8a-c-ares-1.14.0
/nix/store/b5szzfg330pq3nqhyp9ghfa0ppli06hx-curl-7.61.1-bin
/nix/store/8f5ggarbdvm3i6jyhiygr376c00crv3a-nghttp2-1.32.0-bin
/nix/store/9744g3dn8rv6dvsa17wijk5hsxac83va-sqlite-3.24.0-bin
/nix/store/v8w9k5zzfidw4ik5rjxbpf9cfvbrj9s3-zlib-1.2.11
```
