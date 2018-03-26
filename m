From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] "libiconv" fixes re:musl
Date: Mon, 26 Mar 2018 02:27:52 +0000
Message-ID: <37835.c376028892@nixpkgs.nixlore.dev>
In-Reply-To: <37835@nixpkgs.nixlore.dev>
References: <37835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37835#issuecomment-376028892
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37835&attempt_id=707bbed3-68bc-4e45-853b-3ee070cc65c1)

Attempted: gettext, glib, man-db

Partial log (click to expand)
```
gzipping man pages under /nix/store/hbn5id81nwbzzk4b8f8cq0fglhgs4y3i-man-db-2.7.5/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hbn5id81nwbzzk4b8f8cq0fglhgs4y3i-man-db-2.7.5/lib  /nix/store/hbn5id81nwbzzk4b8f8cq0fglhgs4y3i-man-db-2.7.5/libexec  /nix/store/hbn5id81nwbzzk4b8f8cq0fglhgs4y3i-man-db-2.7.5/bin  /nix/store/hbn5id81nwbzzk4b8f8cq0fglhgs4y3i-man-db-2.7.5/sbin
patching script interpreter paths in /nix/store/hbn5id81nwbzzk4b8f8cq0fglhgs4y3i-man-db-2.7.5
checking for references to /build in /nix/store/hbn5id81nwbzzk4b8f8cq0fglhgs4y3i-man-db-2.7.5...
moving /nix/store/hbn5id81nwbzzk4b8f8cq0fglhgs4y3i-man-db-2.7.5/sbin/* to /nix/store/hbn5id81nwbzzk4b8f8cq0fglhgs4y3i-man-db-2.7.5/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/fg7lg9wdv8v9l272pf0pm5mqwq38svll-man-db-2.7.5-doc
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/fg7lg9wdv8v9l272pf0pm5mqwq38svll-man-db-2.7.5-doc
checking for references to /build in /nix/store/fg7lg9wdv8v9l272pf0pm5mqwq38svll-man-db-2.7.5-doc...
```
