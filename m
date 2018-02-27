From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libkate: 0.3.8 -> 0.4.1
Date: Tue, 27 Feb 2018 05:43:37 +0000
Message-ID: <35779.c368754538@nixpkgs.nixlore.dev>
In-Reply-To: <35779@nixpkgs.nixlore.dev>
References: <35779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35779#issuecomment-368754538
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35779&attempt_id=b0ceb338-63d3-4777-a399-e09db7face6b)

Partial log (click to expand)
```
make[1]: Leaving directory '/build/libkate-0.4.1/doc'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/kzxj9ndjd7wyd7881049qp7wfdpzx5a3-libkate-0.4.1
shrinking /nix/store/kzxj9ndjd7wyd7881049qp7wfdpzx5a3-libkate-0.4.1/lib/libkate.so.1.3.0
gzipping man pages under /nix/store/kzxj9ndjd7wyd7881049qp7wfdpzx5a3-libkate-0.4.1/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/kzxj9ndjd7wyd7881049qp7wfdpzx5a3-libkate-0.4.1/lib  /nix/store/kzxj9ndjd7wyd7881049qp7wfdpzx5a3-libkate-0.4.1/bin
patching script interpreter paths in /nix/store/kzxj9ndjd7wyd7881049qp7wfdpzx5a3-libkate-0.4.1
checking for references to /build in /nix/store/kzxj9ndjd7wyd7881049qp7wfdpzx5a3-libkate-0.4.1...
/nix/store/kzxj9ndjd7wyd7881049qp7wfdpzx5a3-libkate-0.4.1
```
