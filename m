From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sundials: 3.1.2 -> 3.2.0
Date: Wed, 03 Oct 2018 08:48:11 +0000
Message-ID: <47719.c426558808@nixpkgs.nixlore.dev>
In-Reply-To: <47719@nixpkgs.nixlore.dev>
References: <47719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47719#issuecomment-426558808
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47719&attempt_id=13c7ee53-7b22-48da-854c-933e21573bb6)

Attempted: sundials

Partial log (click to expand)
```
shrinking /nix/store/0pxqa1bn25j3jlhmhsm2pdkz96n8s2bl-sundials-3.2.0/lib/libsundials_sunlinsolspbcgs.so.1.2.0
shrinking /nix/store/0pxqa1bn25j3jlhmhsm2pdkz96n8s2bl-sundials-3.2.0/lib/libsundials_sunmatrixdense.so.1.2.0
shrinking /nix/store/0pxqa1bn25j3jlhmhsm2pdkz96n8s2bl-sundials-3.2.0/lib/libsundials_sunmatrixband.so.1.2.0
shrinking /nix/store/0pxqa1bn25j3jlhmhsm2pdkz96n8s2bl-sundials-3.2.0/lib/libsundials_sunlinsolsptfqmr.so.1.2.0
shrinking /nix/store/0pxqa1bn25j3jlhmhsm2pdkz96n8s2bl-sundials-3.2.0/lib/libsundials_sunlinsolpcg.so.1.2.0
shrinking /nix/store/0pxqa1bn25j3jlhmhsm2pdkz96n8s2bl-sundials-3.2.0/lib/libsundials_sunmatrixsparse.so.1.2.0
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0pxqa1bn25j3jlhmhsm2pdkz96n8s2bl-sundials-3.2.0/lib
patching script interpreter paths in /nix/store/0pxqa1bn25j3jlhmhsm2pdkz96n8s2bl-sundials-3.2.0
checking for references to /build in /nix/store/0pxqa1bn25j3jlhmhsm2pdkz96n8s2bl-sundials-3.2.0...
```
