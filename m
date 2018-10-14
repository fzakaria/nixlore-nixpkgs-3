From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zstd: 1.3.5 -> 1.3.6
Date: Sun, 14 Oct 2018 13:53:33 +0000
Message-ID: <47965.c429628288@nixpkgs.nixlore.dev>
In-Reply-To: <47965@nixpkgs.nixlore.dev>
References: <47965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47965#issuecomment-429628288
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47965&attempt_id=b9041c65-202e-4cc7-ad37-35a6914d9721)

Attempted: zstd

Partial log (click to expand)
```
shrinking /nix/store/pp25zdr2yv98si7qaspf7qavld5306p3-zstd-1.3.6/lib/libzstd.so.1.3.6
shrinking /nix/store/pp25zdr2yv98si7qaspf7qavld5306p3-zstd-1.3.6/bin/zstd
gzipping man pages under /nix/store/pp25zdr2yv98si7qaspf7qavld5306p3-zstd-1.3.6/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/pp25zdr2yv98si7qaspf7qavld5306p3-zstd-1.3.6/lib  /nix/store/pp25zdr2yv98si7qaspf7qavld5306p3-zstd-1.3.6/bin
patching script interpreter paths in /nix/store/pp25zdr2yv98si7qaspf7qavld5306p3-zstd-1.3.6
/nix/store/pp25zdr2yv98si7qaspf7qavld5306p3-zstd-1.3.6/bin/zstdgrep: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/pp25zdr2yv98si7qaspf7qavld5306p3-zstd-1.3.6/bin/zstdless: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/pp25zdr2yv98si7qaspf7qavld5306p3-zstd-1.3.6...
/nix/store/pp25zdr2yv98si7qaspf7qavld5306p3-zstd-1.3.6
```
