From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zstd: 1.3.6 -> 1.3.7
Date: Mon, 22 Oct 2018 22:43:25 +0000
Message-ID: <48846.c432017020@nixpkgs.nixlore.dev>
In-Reply-To: <48846@nixpkgs.nixlore.dev>
References: <48846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48846#issuecomment-432017020
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48846&attempt_id=0fc07208-da44-412d-bc86-7467de9fd105)

Attempted: zstd

Partial log (click to expand)
```
shrinking /nix/store/ni740gaqp7ir4xhryjvism811jimkl2h-zstd-1.3.7/lib/libzstd.so.1.3.7
shrinking /nix/store/ni740gaqp7ir4xhryjvism811jimkl2h-zstd-1.3.7/bin/zstd
gzipping man pages under /nix/store/ni740gaqp7ir4xhryjvism811jimkl2h-zstd-1.3.7/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ni740gaqp7ir4xhryjvism811jimkl2h-zstd-1.3.7/lib  /nix/store/ni740gaqp7ir4xhryjvism811jimkl2h-zstd-1.3.7/bin
patching script interpreter paths in /nix/store/ni740gaqp7ir4xhryjvism811jimkl2h-zstd-1.3.7
/nix/store/ni740gaqp7ir4xhryjvism811jimkl2h-zstd-1.3.7/bin/zstdless: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/ni740gaqp7ir4xhryjvism811jimkl2h-zstd-1.3.7/bin/zstdgrep: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/ni740gaqp7ir4xhryjvism811jimkl2h-zstd-1.3.7...
/nix/store/ni740gaqp7ir4xhryjvism811jimkl2h-zstd-1.3.7
```
