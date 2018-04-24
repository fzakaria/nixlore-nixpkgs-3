From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libnfsidmap: add missing include, fix w/musl
Date: Tue, 24 Apr 2018 22:17:44 +0000
Message-ID: <39443.c384097799@nixpkgs.nixlore.dev>
In-Reply-To: <39443@nixpkgs.nixlore.dev>
References: <39443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39443#issuecomment-384097799
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39443&attempt_id=14178a06-4d2b-4a14-a2b0-04158199b843)

Attempted: libnfsidmap

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/s2qs7ag4kg819a69c36i12akqfxd3nsc-libnfsidmap-0.25
shrinking /nix/store/s2qs7ag4kg819a69c36i12akqfxd3nsc-libnfsidmap-0.25/lib/libnfsidmap.so.0.3.0
shrinking /nix/store/s2qs7ag4kg819a69c36i12akqfxd3nsc-libnfsidmap-0.25/lib/libnfsidmap/nsswitch.so
shrinking /nix/store/s2qs7ag4kg819a69c36i12akqfxd3nsc-libnfsidmap-0.25/lib/libnfsidmap/static.so
gzipping man pages under /nix/store/s2qs7ag4kg819a69c36i12akqfxd3nsc-libnfsidmap-0.25/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/s2qs7ag4kg819a69c36i12akqfxd3nsc-libnfsidmap-0.25/lib
patching script interpreter paths in /nix/store/s2qs7ag4kg819a69c36i12akqfxd3nsc-libnfsidmap-0.25
checking for references to /build in /nix/store/s2qs7ag4kg819a69c36i12akqfxd3nsc-libnfsidmap-0.25...
/nix/store/s2qs7ag4kg819a69c36i12akqfxd3nsc-libnfsidmap-0.25
```
