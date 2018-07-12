From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpoly: 0.1.5 -> 0.1.7 (noop), cleanup a bit to modern style
Date: Thu, 12 Jul 2018 22:25:45 +0000
Message-ID: <43441.c404669818@nixpkgs.nixlore.dev>
In-Reply-To: <43441@nixpkgs.nixlore.dev>
References: <43441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43441#issuecomment-404669818
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43441&attempt_id=4e38b56e-1e00-402e-8104-e575ca5ba4a8)

Attempted: libpoly

Partial log (click to expand)
```
-- Installing: /nix/store/ql2n9b1x4bgbg3i0mhv1h3pm88m79dbw-libpoly-0.1.7/include/poly/variable_order.h
-- Installing: /nix/store/ql2n9b1x4bgbg3i0mhv1h3pm88m79dbw-libpoly-0.1.7/include/poly/version.h
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ql2n9b1x4bgbg3i0mhv1h3pm88m79dbw-libpoly-0.1.7
shrinking /nix/store/ql2n9b1x4bgbg3i0mhv1h3pm88m79dbw-libpoly-0.1.7/lib/libpoly.so.0.1.7
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ql2n9b1x4bgbg3i0mhv1h3pm88m79dbw-libpoly-0.1.7/lib
patching script interpreter paths in /nix/store/ql2n9b1x4bgbg3i0mhv1h3pm88m79dbw-libpoly-0.1.7
checking for references to /build in /nix/store/ql2n9b1x4bgbg3i0mhv1h3pm88m79dbw-libpoly-0.1.7...
/nix/store/ql2n9b1x4bgbg3i0mhv1h3pm88m79dbw-libpoly-0.1.7
```
