From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] x11idle: update version, repository
Date: Sat, 16 Jun 2018 22:34:49 +0000
Message-ID: <35676.c397842514@nixpkgs.nixlore.dev>
In-Reply-To: <35676@nixpkgs.nixlore.dev>
References: <35676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35676#issuecomment-397842514
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35676&attempt_id=c0abaf2f-79e8-4743-a8c1-f90c6c56b7ec)

Attempted: x11idle

Partial log (click to expand)
```
 * [new tag]         2.1        -> 2.1
 * [new tag]         2.2        -> 2.2
 * [new tag]         2.3        -> 2.3
 * [new tag]         2.4        -> 2.4
 * [new tag]         2.5        -> 2.5
Switched to a new branch 'fetchgit'
removing `.git'...
fixed-output derivation produced path '/nix/store/v9vcw71q0fvs933br28d551vsa8106bd-org-mode-54abd0f' with sha256 hash '06g7jbl0mb5s33g097c7my336njmyr2xwrfwhaxcgpv5nqps4xif' instead of the expected hash '08fc8r0krk5awb121a0x3azqx2az6xnbs0yj74d25fja0n2ap7q8'
cannot build derivation '/nix/store/jcsxqkm9n92qyrz3pk75r91y395x1wg2-x11idle-unstable-2018-06-16.drv': 1 dependencies couldn't be built
error: build of '/nix/store/jcsxqkm9n92qyrz3pk75r91y395x1wg2-x11idle-unstable-2018-06-16.drv' failed
```
