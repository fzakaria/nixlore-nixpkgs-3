From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] libimobiledevice updates
Date: Tue, 14 Aug 2018 12:42:19 +0000
Message-ID: <44966.c412858102@nixpkgs.nixlore.dev>
In-Reply-To: <44966@nixpkgs.nixlore.dev>
References: <44966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44966#issuecomment-412858102
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44966&attempt_id=8284d595-c25e-4ff3-b7b0-06de5dd6ed9f)

Attempted: usbmuxd, libusbmuxd, libimobiledevice, ifuse, gtkpod

Partial log (click to expand)
```
gzipping man pages under /nix/store/7pg6q5hz12xkbga366nplrjkbp883bj2-ifuse-1.1.3/share/man/
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7pg6q5hz12xkbga366nplrjkbp883bj2-ifuse-1.1.3/bin
patching script interpreter paths in /nix/store/7pg6q5hz12xkbga366nplrjkbp883bj2-ifuse-1.1.3
checking for references to /build in /nix/store/7pg6q5hz12xkbga366nplrjkbp883bj2-ifuse-1.1.3...
/nix/store/ldz796ifkhc3xynb4kspxlk0b3rnq5cw-usbmuxd-2018-07-22
/nix/store/byb2k2mqpcfdsb79cvdddqavr24qc8w5-libusbmuxd-2018-07-23
/nix/store/jz71vvvh3a0jd4gcsj3pf0zlb9fz0wj5-libimobiledevice-2018-07-24
/nix/store/7pg6q5hz12xkbga366nplrjkbp883bj2-ifuse-1.1.3
/nix/store/w59vc101bhnn8sxj73mh5lq0d7dc0p8i-gtkpod-2.1.5
```
