From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgsf: 1.14.41 -> 1.14.42
Date: Tue, 27 Feb 2018 14:17:06 +0000
Message-ID: <35772.c368891949@nixpkgs.nixlore.dev>
In-Reply-To: <35772@nixpkgs.nixlore.dev>
References: <35772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35772#issuecomment-368891949
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35772&attempt_id=04235cd7-eb03-4cc7-a04e-8d7fe2712a40)

Partial log (click to expand)
```
strip is /nix/store/3l67pallq6xda4rgygnpaj8rhcqvzh6d-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/pni6f6qjm1wg6fdqgzhsaxrv732v6xcd-libgsf-1.14.42/lib  /nix/store/pni6f6qjm1wg6fdqgzhsaxrv732v6xcd-libgsf-1.14.42/bin
patching script interpreter paths in /nix/store/pni6f6qjm1wg6fdqgzhsaxrv732v6xcd-libgsf-1.14.42
checking for references to /build in /nix/store/pni6f6qjm1wg6fdqgzhsaxrv732v6xcd-libgsf-1.14.42...
shrinking RPATHs of ELF executables and libraries in /nix/store/2pgi947g1p2q99lkwcmcvpv1ljfkfdl7-libgsf-1.14.42-dev
strip is /nix/store/3l67pallq6xda4rgygnpaj8rhcqvzh6d-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/2pgi947g1p2q99lkwcmcvpv1ljfkfdl7-libgsf-1.14.42-dev/lib
patching script interpreter paths in /nix/store/2pgi947g1p2q99lkwcmcvpv1ljfkfdl7-libgsf-1.14.42-dev
checking for references to /build in /nix/store/2pgi947g1p2q99lkwcmcvpv1ljfkfdl7-libgsf-1.14.42-dev...
/nix/store/pni6f6qjm1wg6fdqgzhsaxrv732v6xcd-libgsf-1.14.42
```
