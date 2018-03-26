From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] musl-fts: setup-hook to add -lfts, use in xar and libselinux
Date: Mon, 26 Mar 2018 19:17:22 +0000
Message-ID: <37885.c376280324@nixpkgs.nixlore.dev>
In-Reply-To: <37885@nixpkgs.nixlore.dev>
References: <37885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37885#issuecomment-376280324
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37885&attempt_id=f82a7844-aec2-4b9b-86a1-370fa9727b41)

Attempted: libselinux, musl-fts, xar

Partial log (click to expand)
```
shrinking /nix/store/jx7gshl0f39rl94qy1kbjglxrn4aslf6-xar-1.6.1/bin/xar
shrinking /nix/store/jx7gshl0f39rl94qy1kbjglxrn4aslf6-xar-1.6.1/lib/libxar.so.1
gzipping man pages under /nix/store/jx7gshl0f39rl94qy1kbjglxrn4aslf6-xar-1.6.1/share/man/
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jx7gshl0f39rl94qy1kbjglxrn4aslf6-xar-1.6.1/lib  /nix/store/jx7gshl0f39rl94qy1kbjglxrn4aslf6-xar-1.6.1/bin
patching script interpreter paths in /nix/store/jx7gshl0f39rl94qy1kbjglxrn4aslf6-xar-1.6.1
checking for references to /build in /nix/store/jx7gshl0f39rl94qy1kbjglxrn4aslf6-xar-1.6.1...
/nix/store/agsps25jc7cv6sgdkx2mm3b94vih8zi1-libselinux-2.4
/nix/store/dp7f4dcppr6q2fih46dxbn8y60d574r8-musl-fts-2017-01-13
/nix/store/jx7gshl0f39rl94qy1kbjglxrn4aslf6-xar-1.6.1
```
