From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] appstream-glib: 0.7.9 -> 0.7.10
Date: Tue, 21 Aug 2018 13:15:36 +0000
Message-ID: <43785.c414669628@nixpkgs.nixlore.dev>
In-Reply-To: <43785@nixpkgs.nixlore.dev>
References: <43785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43785#issuecomment-414669628
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43785&attempt_id=96e1b2c9-1a92-4b67-8e33-dc0459e69e0e)

Attempted: appstream-glib

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/9g2k9qpx4za86cw03h97a9jc3q4y030h-appstream-glib-0.7.10-man
gzipping man pages under /nix/store/9g2k9qpx4za86cw03h97a9jc3q4y030h-appstream-glib-0.7.10-man/share/man/
strip is /nix/store/4md2i310zklkkl5j41yw70gcwgn4kav5-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/9g2k9qpx4za86cw03h97a9jc3q4y030h-appstream-glib-0.7.10-man
checking for references to /build in /nix/store/9g2k9qpx4za86cw03h97a9jc3q4y030h-appstream-glib-0.7.10-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/c510yimijjxvi6bj5gqsr59di9rl6xk4-appstream-glib-0.7.10-installedTests
strip is /nix/store/4md2i310zklkkl5j41yw70gcwgn4kav5-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/c510yimijjxvi6bj5gqsr59di9rl6xk4-appstream-glib-0.7.10-installedTests
checking for references to /build in /nix/store/c510yimijjxvi6bj5gqsr59di9rl6xk4-appstream-glib-0.7.10-installedTests...
/nix/store/fnxagwf2g1z5v7pfkbh8gzy5hak7nsm1-appstream-glib-0.7.10
```
