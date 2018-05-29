From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sqlite: do not contaminate dependent libtool-based projects with sqlite dependencies
Date: Tue, 29 May 2018 15:15:56 +0000
Message-ID: <41211.c392815292@nixpkgs.nixlore.dev>
In-Reply-To: <41211@nixpkgs.nixlore.dev>
References: <41211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41211#issuecomment-392815292
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41211&attempt_id=db5abeae-d1b4-4f1a-af24-343cf6614ed3)

Attempted: sqlite

Partial log (click to expand)
```
checking for references to /build in /nix/store/d07xbarzhj87gny9l96msszgm78k23pp-sqlite-3.23.1-dev...
separating debug info from /nix/store/5ikcl119y2zh4kcms34r68wzr2mr43qr-sqlite-3.23.1/lib/libsqlite3.so.0.8.6 (build ID 9ae92ddc4c0249f2e684f2600be29d354d324ceb)
shrinking RPATHs of ELF executables and libraries in /nix/store/5ikcl119y2zh4kcms34r68wzr2mr43qr-sqlite-3.23.1
shrinking /nix/store/5ikcl119y2zh4kcms34r68wzr2mr43qr-sqlite-3.23.1/lib/libsqlite3.so.0.8.6
patching script interpreter paths in /nix/store/5ikcl119y2zh4kcms34r68wzr2mr43qr-sqlite-3.23.1
checking for references to /build in /nix/store/5ikcl119y2zh4kcms34r68wzr2mr43qr-sqlite-3.23.1...
shrinking RPATHs of ELF executables and libraries in /nix/store/dn1fyrj03qxz0mzbdfdyavk9adzwmvnc-sqlite-3.23.1-debug
patching script interpreter paths in /nix/store/dn1fyrj03qxz0mzbdfdyavk9adzwmvnc-sqlite-3.23.1-debug
checking for references to /build in /nix/store/dn1fyrj03qxz0mzbdfdyavk9adzwmvnc-sqlite-3.23.1-debug...
/nix/store/7aczjy7h4j076d3iv5i7gzwwp3z2xxm4-sqlite-3.23.1-bin
```
