From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rclone: 1.44 -> 1.45
Date: Thu, 29 Nov 2018 01:27:31 +0000
Message-ID: <51186.c442670676@nixpkgs.nixlore.dev>
In-Reply-To: <51186@nixpkgs.nixlore.dev>
References: <51186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51186#issuecomment-442670676
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51186&attempt_id=df85afcf-56aa-4ceb-8d34-fa6594c6a9dd)

Attempted: rclone

Partial log (click to expand)
```
strip is /nix/store/qjrnv0qw44bw1hc23zhfh26xd1c25dfs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/bjfz85q5vbnk69di5b1yd17w0i89ma2l-rclone-1.45-bin/bin
patching script interpreter paths in /nix/store/bjfz85q5vbnk69di5b1yd17w0i89ma2l-rclone-1.45-bin
checking for references to /build in /nix/store/bjfz85q5vbnk69di5b1yd17w0i89ma2l-rclone-1.45-bin...
strip is /nix/store/qjrnv0qw44bw1hc23zhfh26xd1c25dfs-binutils-2.30/bin/strip
shrinking RPATHs of ELF executables and libraries in /nix/store/pcz2wlhx9adxgzjrl8mbni7cb7m8ggqs-rclone-1.45-man
gzipping man pages under /nix/store/pcz2wlhx9adxgzjrl8mbni7cb7m8ggqs-rclone-1.45-man/share/man/
strip is /nix/store/qjrnv0qw44bw1hc23zhfh26xd1c25dfs-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/pcz2wlhx9adxgzjrl8mbni7cb7m8ggqs-rclone-1.45-man
checking for references to /build in /nix/store/pcz2wlhx9adxgzjrl8mbni7cb7m8ggqs-rclone-1.45-man...
```
