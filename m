From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] file: 5.32 -> 5.33
Date: Tue, 17 Apr 2018 12:28:14 +0000
Message-ID: <39063.c381974331@nixpkgs.nixlore.dev>
In-Reply-To: <39063@nixpkgs.nixlore.dev>
References: <39063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39063#issuecomment-381974331
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39063&attempt_id=90cfc558-c4dd-49bb-a138-f3323c0e156a)

Attempted: file

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/7c3aqy7r6d7fwar6j115g1vl91yxypv2-file-5.33
shrinking /nix/store/7c3aqy7r6d7fwar6j115g1vl91yxypv2-file-5.33/bin/file
shrinking /nix/store/7c3aqy7r6d7fwar6j115g1vl91yxypv2-file-5.33/lib/libmagic.so.1.0.0
gzipping man pages under /nix/store/7c3aqy7r6d7fwar6j115g1vl91yxypv2-file-5.33/share/man/
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7c3aqy7r6d7fwar6j115g1vl91yxypv2-file-5.33/lib  /nix/store/7c3aqy7r6d7fwar6j115g1vl91yxypv2-file-5.33/bin
patching script interpreter paths in /nix/store/7c3aqy7r6d7fwar6j115g1vl91yxypv2-file-5.33
checking for references to /build in /nix/store/7c3aqy7r6d7fwar6j115g1vl91yxypv2-file-5.33...
/nix/store/7c3aqy7r6d7fwar6j115g1vl91yxypv2-file-5.33
```
