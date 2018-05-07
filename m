From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fswatch: 1.11.2 -> 1.11.3
Date: Mon, 07 May 2018 11:04:07 +0000
Message-ID: <40106.c387031683@nixpkgs.nixlore.dev>
In-Reply-To: <40106@nixpkgs.nixlore.dev>
References: <40106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40106#issuecomment-387031683
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40106&attempt_id=9d8d3988-70e3-47dd-8b82-105f78b3bb97)

Attempted: fswatch

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/c05hlqp57zslb3imjx6m5dary3ak601d-fswatch-1.11.3
shrinking /nix/store/c05hlqp57zslb3imjx6m5dary3ak601d-fswatch-1.11.3/bin/fswatch
shrinking /nix/store/c05hlqp57zslb3imjx6m5dary3ak601d-fswatch-1.11.3/lib/libfswatch.so.9.1.0
gzipping man pages under /nix/store/c05hlqp57zslb3imjx6m5dary3ak601d-fswatch-1.11.3/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/c05hlqp57zslb3imjx6m5dary3ak601d-fswatch-1.11.3/lib  /nix/store/c05hlqp57zslb3imjx6m5dary3ak601d-fswatch-1.11.3/bin
patching script interpreter paths in /nix/store/c05hlqp57zslb3imjx6m5dary3ak601d-fswatch-1.11.3
checking for references to /build in /nix/store/c05hlqp57zslb3imjx6m5dary3ak601d-fswatch-1.11.3...
```
