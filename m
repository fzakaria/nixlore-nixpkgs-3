From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] x265: 2.7 -> 2.9
Date: Thu, 15 Nov 2018 21:13:30 +0000
Message-ID: <50362.c439192138@nixpkgs.nixlore.dev>
In-Reply-To: <50362@nixpkgs.nixlore.dev>
References: <50362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50362#issuecomment-439192138
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50362&attempt_id=c856012d-98dc-49b0-8b72-121fa78a0fb1)

Attempted: x265

Partial log (click to expand)
```
-- Installing: /nix/store/71kbfhfmijf866apm310bm8wm7x5caa7-x265-2.9/bin/x265
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/71kbfhfmijf866apm310bm8wm7x5caa7-x265-2.9
shrinking /nix/store/71kbfhfmijf866apm310bm8wm7x5caa7-x265-2.9/bin/x265
shrinking /nix/store/71kbfhfmijf866apm310bm8wm7x5caa7-x265-2.9/lib/libx265.so.165
strip is /nix/store/53d3iay2ywwsfl0jzwm8pw7g8729h10g-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/71kbfhfmijf866apm310bm8wm7x5caa7-x265-2.9/lib  /nix/store/71kbfhfmijf866apm310bm8wm7x5caa7-x265-2.9/bin
patching script interpreter paths in /nix/store/71kbfhfmijf866apm310bm8wm7x5caa7-x265-2.9
checking for references to /build in /nix/store/71kbfhfmijf866apm310bm8wm7x5caa7-x265-2.9...
/nix/store/71kbfhfmijf866apm310bm8wm7x5caa7-x265-2.9
```
