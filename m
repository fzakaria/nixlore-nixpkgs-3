From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpv: patch shebang for macOS
Date: Fri, 27 Jul 2018 10:02:34 +0000
Message-ID: <44147.c408373438@nixpkgs.nixlore.dev>
In-Reply-To: <44147@nixpkgs.nixlore.dev>
References: <44147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44147#issuecomment-408373438
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44147&attempt_id=35127f18-bd70-45c7-9f14-02a9deeb0bf8)

Attempted: mpv

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/xs1yllzzvqhsv9g3w7jgb6wx7jiqvk64-mpv-0.29.0
shrinking /nix/store/xs1yllzzvqhsv9g3w7jgb6wx7jiqvk64-mpv-0.29.0/lib/libmpv.so.1.101.0
shrinking /nix/store/xs1yllzzvqhsv9g3w7jgb6wx7jiqvk64-mpv-0.29.0/bin/.mpv-wrapped
gzipping man pages under /nix/store/xs1yllzzvqhsv9g3w7jgb6wx7jiqvk64-mpv-0.29.0/share/man/
strip is /nix/store/a245zacjzf3qw0davhvlfarihcy2yyrc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xs1yllzzvqhsv9g3w7jgb6wx7jiqvk64-mpv-0.29.0/lib  /nix/store/xs1yllzzvqhsv9g3w7jgb6wx7jiqvk64-mpv-0.29.0/bin
patching script interpreter paths in /nix/store/xs1yllzzvqhsv9g3w7jgb6wx7jiqvk64-mpv-0.29.0
checking for references to /build in /nix/store/xs1yllzzvqhsv9g3w7jgb6wx7jiqvk64-mpv-0.29.0...
/nix/store/xs1yllzzvqhsv9g3w7jgb6wx7jiqvk64-mpv-0.29.0
```
