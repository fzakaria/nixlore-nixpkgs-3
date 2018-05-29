From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtkd: dontStrip as a workaround for binutils strip problem
Date: Tue, 29 May 2018 22:42:35 +0000
Message-ID: <41226.c392971272@nixpkgs.nixlore.dev>
In-Reply-To: <41226@nixpkgs.nixlore.dev>
References: <41226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41226#issuecomment-392971272
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41226&attempt_id=d2b05242-9ee8-49ae-941a-45a68dd5d67f)

Attempted: gtkd, tilix

Partial log (click to expand)
```
Wrapping program /nix/store/3q29mcfbkv9iy0gi2w4nhzmsaf6bvjcx-tilix-1.7.1/bin/tilix
shrinking RPATHs of ELF executables and libraries in /nix/store/3q29mcfbkv9iy0gi2w4nhzmsaf6bvjcx-tilix-1.7.1
shrinking /nix/store/3q29mcfbkv9iy0gi2w4nhzmsaf6bvjcx-tilix-1.7.1/bin/.tilix-wrapped
gzipping man pages under /nix/store/3q29mcfbkv9iy0gi2w4nhzmsaf6bvjcx-tilix-1.7.1/share/man/
strip is /nix/store/92d2ifxcni4n3zx9s8wnkcjlvnx5ajlc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3q29mcfbkv9iy0gi2w4nhzmsaf6bvjcx-tilix-1.7.1/bin
patching script interpreter paths in /nix/store/3q29mcfbkv9iy0gi2w4nhzmsaf6bvjcx-tilix-1.7.1
checking for references to /build in /nix/store/3q29mcfbkv9iy0gi2w4nhzmsaf6bvjcx-tilix-1.7.1...
/nix/store/c3cmgysgd34vmd1wsk3wvbl05rm4wrvr-gtkd-3.6.5
/nix/store/3q29mcfbkv9iy0gi2w4nhzmsaf6bvjcx-tilix-1.7.1
```
