From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zstd: 1.3.4 -> 1.3.5
Date: Tue, 03 Jul 2018 14:32:09 +0000
Message-ID: <42913.c402178492@nixpkgs.nixlore.dev>
In-Reply-To: <42913@nixpkgs.nixlore.dev>
References: <42913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42913#issuecomment-402178492
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42913&attempt_id=48d45fb3-8d3a-48fc-9599-92eafd9a4bef)

Attempted: zstd

Partial log (click to expand)
```
shrinking /nix/store/vsqyqc300v387dx4wpml7n7swdc404ya-zstd-1.3.5/bin/zstd
shrinking /nix/store/vsqyqc300v387dx4wpml7n7swdc404ya-zstd-1.3.5/lib/libzstd.so.1.3.5
gzipping man pages under /nix/store/vsqyqc300v387dx4wpml7n7swdc404ya-zstd-1.3.5/share/man/
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vsqyqc300v387dx4wpml7n7swdc404ya-zstd-1.3.5/lib  /nix/store/vsqyqc300v387dx4wpml7n7swdc404ya-zstd-1.3.5/bin
patching script interpreter paths in /nix/store/vsqyqc300v387dx4wpml7n7swdc404ya-zstd-1.3.5
/nix/store/vsqyqc300v387dx4wpml7n7swdc404ya-zstd-1.3.5/bin/zstdgrep: interpreter directive changed from "/bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
/nix/store/vsqyqc300v387dx4wpml7n7swdc404ya-zstd-1.3.5/bin/zstdless: interpreter directive changed from "/bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/vsqyqc300v387dx4wpml7n7swdc404ya-zstd-1.3.5...
/nix/store/vsqyqc300v387dx4wpml7n7swdc404ya-zstd-1.3.5
```
