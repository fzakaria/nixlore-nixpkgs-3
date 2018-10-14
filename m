From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zstd: 1.3.5 -> 1.3.6
Date: Sun, 14 Oct 2018 08:39:42 +0000
Message-ID: <47965.c429607113@nixpkgs.nixlore.dev>
In-Reply-To: <47965@nixpkgs.nixlore.dev>
References: <47965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47965#issuecomment-429607113
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47965&attempt_id=de0d4232-9138-46e9-a609-c41c8f747711)

Attempted: zstd

Partial log (click to expand)
```
shrinking /nix/store/pp25zdr2yv98si7qaspf7qavld5306p3-zstd-1.3.6/bin/zstd
shrinking /nix/store/pp25zdr2yv98si7qaspf7qavld5306p3-zstd-1.3.6/lib/libzstd.so.1.3.6
gzipping man pages under /nix/store/pp25zdr2yv98si7qaspf7qavld5306p3-zstd-1.3.6/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/pp25zdr2yv98si7qaspf7qavld5306p3-zstd-1.3.6/lib  /nix/store/pp25zdr2yv98si7qaspf7qavld5306p3-zstd-1.3.6/bin
patching script interpreter paths in /nix/store/pp25zdr2yv98si7qaspf7qavld5306p3-zstd-1.3.6
/nix/store/pp25zdr2yv98si7qaspf7qavld5306p3-zstd-1.3.6/bin/zstdgrep: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/pp25zdr2yv98si7qaspf7qavld5306p3-zstd-1.3.6/bin/zstdless: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/pp25zdr2yv98si7qaspf7qavld5306p3-zstd-1.3.6...
/nix/store/pp25zdr2yv98si7qaspf7qavld5306p3-zstd-1.3.6
```
