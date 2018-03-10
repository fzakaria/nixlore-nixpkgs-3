From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] x265: 2.6 -> 2.7
Date: Sat, 10 Mar 2018 03:24:53 +0000
Message-ID: <36721.c371998866@nixpkgs.nixlore.dev>
In-Reply-To: <36721@nixpkgs.nixlore.dev>
References: <36721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36721#issuecomment-371998866
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36721&attempt_id=42c3b875-50a1-4685-9b28-74ceb3b5c88f)

Partial log (click to expand)
```
-- Installing: /nix/store/96b1zisdf7jfvr853932xzhcivr1d4l5-x265-2.7/bin/x265
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/96b1zisdf7jfvr853932xzhcivr1d4l5-x265-2.7
shrinking /nix/store/96b1zisdf7jfvr853932xzhcivr1d4l5-x265-2.7/bin/x265
shrinking /nix/store/96b1zisdf7jfvr853932xzhcivr1d4l5-x265-2.7/lib/libx265.so.151
strip is /nix/store/fib7s4bkwwh54jz3b9yhb3sqmlcdks0n-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/96b1zisdf7jfvr853932xzhcivr1d4l5-x265-2.7/lib  /nix/store/96b1zisdf7jfvr853932xzhcivr1d4l5-x265-2.7/bin
patching script interpreter paths in /nix/store/96b1zisdf7jfvr853932xzhcivr1d4l5-x265-2.7
checking for references to /build in /nix/store/96b1zisdf7jfvr853932xzhcivr1d4l5-x265-2.7...
/nix/store/96b1zisdf7jfvr853932xzhcivr1d4l5-x265-2.7
```
