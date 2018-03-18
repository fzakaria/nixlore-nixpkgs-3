From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appstream-glib: 0.7.6 -> 0.7.7
Date: Sun, 18 Mar 2018 01:06:51 +0000
Message-ID: <37266.c373964793@nixpkgs.nixlore.dev>
In-Reply-To: <37266@nixpkgs.nixlore.dev>
References: <37266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37266#issuecomment-373964793
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37266&attempt_id=22f9f4d6-eb26-44af-bd84-4bee09fb1837)

Attempted: appstream-glib

Partial log (click to expand)
```
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/vhhakbv01567fv5d4mgzzmfjl9yrk208-appstream-glib-0.7.7-dev/lib
patching script interpreter paths in /nix/store/vhhakbv01567fv5d4mgzzmfjl9yrk208-appstream-glib-0.7.7-dev
checking for references to /build in /nix/store/vhhakbv01567fv5d4mgzzmfjl9yrk208-appstream-glib-0.7.7-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/xagr046p6x01agvh76f2mlcnr9v4glh7-appstream-glib-0.7.7-man
gzipping man pages under /nix/store/xagr046p6x01agvh76f2mlcnr9v4glh7-appstream-glib-0.7.7-man/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/xagr046p6x01agvh76f2mlcnr9v4glh7-appstream-glib-0.7.7-man
checking for references to /build in /nix/store/xagr046p6x01agvh76f2mlcnr9v4glh7-appstream-glib-0.7.7-man...
/nix/store/brwc3b2jcc6d0gv1396m1lvwy18j62fh-appstream-glib-0.7.7
```
