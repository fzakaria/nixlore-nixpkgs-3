From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eigen3_3: 3.3.4 -> 3.3.5
Date: Tue, 23 Oct 2018 19:03:35 +0000
Message-ID: <48908.c432378135@nixpkgs.nixlore.dev>
In-Reply-To: <48908@nixpkgs.nixlore.dev>
References: <48908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48908#issuecomment-432378135
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48908&attempt_id=7623f6d3-d7df-4ced-8e09-9fb54e857065)

Attempted: halide, libfive, appleseed

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/yab8d9ckg0xk01s82hrn7yqycnkrfqij-halide-2018.02.15
shrinking /nix/store/yab8d9ckg0xk01s82hrn7yqycnkrfqij-halide-2018.02.15/bin/HalideTraceViz
shrinking /nix/store/yab8d9ckg0xk01s82hrn7yqycnkrfqij-halide-2018.02.15/bin/HalideTraceDump
shrinking /nix/store/yab8d9ckg0xk01s82hrn7yqycnkrfqij-halide-2018.02.15/lib/libHalide.so
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/yab8d9ckg0xk01s82hrn7yqycnkrfqij-halide-2018.02.15/lib  /nix/store/yab8d9ckg0xk01s82hrn7yqycnkrfqij-halide-2018.02.15/bin
patching script interpreter paths in /nix/store/yab8d9ckg0xk01s82hrn7yqycnkrfqij-halide-2018.02.15
checking for references to /build in /nix/store/yab8d9ckg0xk01s82hrn7yqycnkrfqij-halide-2018.02.15...
error: build of '/nix/store/afnhgb2zn1m6fwlgwq7cxkw8g31mf46x-appleseed-1.9.0-beta.drv' failed
```
