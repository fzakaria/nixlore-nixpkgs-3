From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] file: 5.32 -> 5.33
Date: Tue, 17 Apr 2018 12:27:52 +0000
Message-ID: <39063.c381974219@nixpkgs.nixlore.dev>
In-Reply-To: <39063@nixpkgs.nixlore.dev>
References: <39063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39063#issuecomment-381974219
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39063&attempt_id=618b2149-a88c-4049-a783-de4750e44bd0)

Attempted: file

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/n5afz3w8g0mj9pf5qcndb3kdz4jbljca-file-5.33
shrinking /nix/store/n5afz3w8g0mj9pf5qcndb3kdz4jbljca-file-5.33/bin/file
shrinking /nix/store/n5afz3w8g0mj9pf5qcndb3kdz4jbljca-file-5.33/lib/libmagic.so.1.0.0
gzipping man pages under /nix/store/n5afz3w8g0mj9pf5qcndb3kdz4jbljca-file-5.33/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/n5afz3w8g0mj9pf5qcndb3kdz4jbljca-file-5.33/lib  /nix/store/n5afz3w8g0mj9pf5qcndb3kdz4jbljca-file-5.33/bin
patching script interpreter paths in /nix/store/n5afz3w8g0mj9pf5qcndb3kdz4jbljca-file-5.33
checking for references to /build in /nix/store/n5afz3w8g0mj9pf5qcndb3kdz4jbljca-file-5.33...
/nix/store/n5afz3w8g0mj9pf5qcndb3kdz4jbljca-file-5.33
```
