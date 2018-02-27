From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liburcu: 0.9.5 -> 0.10.1
Date: Tue, 27 Feb 2018 06:14:03 +0000
Message-ID: <35810.c368759303@nixpkgs.nixlore.dev>
In-Reply-To: <35810@nixpkgs.nixlore.dev>
References: <35810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35810#issuecomment-368759303
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35810&attempt_id=6901ec80-a7f0-4b54-8e49-a5b878b34177)

Partial log (click to expand)
```
shrinking /nix/store/h1l0h2kv4x2r1y7z2n4dcfsb5y6f1wfs-liburcu-0.10.1/lib/liburcu-signal.so.6.0.0
shrinking /nix/store/h1l0h2kv4x2r1y7z2n4dcfsb5y6f1wfs-liburcu-0.10.1/lib/liburcu-mb.so.6.0.0
shrinking /nix/store/h1l0h2kv4x2r1y7z2n4dcfsb5y6f1wfs-liburcu-0.10.1/lib/liburcu-qsbr.so.6.0.0
shrinking /nix/store/h1l0h2kv4x2r1y7z2n4dcfsb5y6f1wfs-liburcu-0.10.1/lib/liburcu.so.6.0.0
shrinking /nix/store/h1l0h2kv4x2r1y7z2n4dcfsb5y6f1wfs-liburcu-0.10.1/lib/liburcu-common.so.6.0.0
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/h1l0h2kv4x2r1y7z2n4dcfsb5y6f1wfs-liburcu-0.10.1/lib
patching script interpreter paths in /nix/store/h1l0h2kv4x2r1y7z2n4dcfsb5y6f1wfs-liburcu-0.10.1
checking for references to /build in /nix/store/h1l0h2kv4x2r1y7z2n4dcfsb5y6f1wfs-liburcu-0.10.1...
/nix/store/h1l0h2kv4x2r1y7z2n4dcfsb5y6f1wfs-liburcu-0.10.1
```
