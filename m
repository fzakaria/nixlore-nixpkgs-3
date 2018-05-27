From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add dependencies of repology
Date: Sun, 27 May 2018 16:28:46 +0000
Message-ID: <41118.c392345217@nixpkgs.nixlore.dev>
In-Reply-To: <41118@nixpkgs.nixlore.dev>
References: <41118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41118#issuecomment-392345217
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41118&attempt_id=1f7ee242-0d02-4ad0-8034-36f2554e1fa3)

Attempted: libversion

Partial log (click to expand)
```
-- Installing: /nix/store/wh3sbw94wzrw59x2wz2ni1xirpcvnys2-libversion-2.6.0/bin/version_compare
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/wh3sbw94wzrw59x2wz2ni1xirpcvnys2-libversion-2.6.0
shrinking /nix/store/wh3sbw94wzrw59x2wz2ni1xirpcvnys2-libversion-2.6.0/bin/version_compare
shrinking /nix/store/wh3sbw94wzrw59x2wz2ni1xirpcvnys2-libversion-2.6.0/lib/libversion.so.0.0.0
strip is /nix/store/92d2ifxcni4n3zx9s8wnkcjlvnx5ajlc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/wh3sbw94wzrw59x2wz2ni1xirpcvnys2-libversion-2.6.0/lib  /nix/store/wh3sbw94wzrw59x2wz2ni1xirpcvnys2-libversion-2.6.0/bin
patching script interpreter paths in /nix/store/wh3sbw94wzrw59x2wz2ni1xirpcvnys2-libversion-2.6.0
checking for references to /build in /nix/store/wh3sbw94wzrw59x2wz2ni1xirpcvnys2-libversion-2.6.0...
/nix/store/wh3sbw94wzrw59x2wz2ni1xirpcvnys2-libversion-2.6.0
```
