From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] help2man: 1.47.7 -> 1.47.8
Date: Sat, 10 Nov 2018 01:17:42 +0000
Message-ID: <50094.c437544055@nixpkgs.nixlore.dev>
In-Reply-To: <50094@nixpkgs.nixlore.dev>
References: <50094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50094#issuecomment-437544055
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50094&attempt_id=2b1b7c3c-f8d7-4b31-bcff-d3ca756bf04a)

Attempted: help2man

Partial log (click to expand)
```
mkdir -p -- /nix/store/16j5dxjmjg8imzx7l1q5cf6fxwi8prqh-help2man-1.47.8/share/man/ru/man1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/16j5dxjmjg8imzx7l1q5cf6fxwi8prqh-help2man-1.47.8
shrinking /nix/store/16j5dxjmjg8imzx7l1q5cf6fxwi8prqh-help2man-1.47.8/lib/help2man/bindtextdomain.so
gzipping man pages under /nix/store/16j5dxjmjg8imzx7l1q5cf6fxwi8prqh-help2man-1.47.8/share/man/
strip is /nix/store/426i2d272x6c8j4shwl1377xj2cf1ijj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/16j5dxjmjg8imzx7l1q5cf6fxwi8prqh-help2man-1.47.8/lib  /nix/store/16j5dxjmjg8imzx7l1q5cf6fxwi8prqh-help2man-1.47.8/bin
patching script interpreter paths in /nix/store/16j5dxjmjg8imzx7l1q5cf6fxwi8prqh-help2man-1.47.8
checking for references to /build in /nix/store/16j5dxjmjg8imzx7l1q5cf6fxwi8prqh-help2man-1.47.8...
/nix/store/16j5dxjmjg8imzx7l1q5cf6fxwi8prqh-help2man-1.47.8
```
