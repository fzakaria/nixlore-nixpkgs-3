From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmesode: 0.9.1 -> 0.9.2
Date: Fri, 12 Oct 2018 20:54:13 +0000
Message-ID: <47767.c429459184@nixpkgs.nixlore.dev>
In-Reply-To: <47767@nixpkgs.nixlore.dev>
References: <47767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47767#issuecomment-429459184
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47767&attempt_id=1417f5ca-ba36-4a3d-b363-d0000f593048)

Attempted: profanity

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/3g5jcxwgj8vysrxy3jmmyszjyy9sw5xm-profanity-0.5.1
shrinking /nix/store/3g5jcxwgj8vysrxy3jmmyszjyy9sw5xm-profanity-0.5.1/lib/libprofanity.so
shrinking /nix/store/3g5jcxwgj8vysrxy3jmmyszjyy9sw5xm-profanity-0.5.1/bin/profanity
gzipping man pages under /nix/store/3g5jcxwgj8vysrxy3jmmyszjyy9sw5xm-profanity-0.5.1/share/man/
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3g5jcxwgj8vysrxy3jmmyszjyy9sw5xm-profanity-0.5.1/lib  /nix/store/3g5jcxwgj8vysrxy3jmmyszjyy9sw5xm-profanity-0.5.1/bin
patching script interpreter paths in /nix/store/3g5jcxwgj8vysrxy3jmmyszjyy9sw5xm-profanity-0.5.1
checking for references to /build in /nix/store/3g5jcxwgj8vysrxy3jmmyszjyy9sw5xm-profanity-0.5.1...
/nix/store/3g5jcxwgj8vysrxy3jmmyszjyy9sw5xm-profanity-0.5.1
```
