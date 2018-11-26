From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] valgrind: Disable parallel building
Date: Mon, 26 Nov 2018 21:29:50 +0000
Message-ID: <51082.c441805031@nixpkgs.nixlore.dev>
In-Reply-To: <51082@nixpkgs.nixlore.dev>
References: <51082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51082#issuecomment-441805031
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51082&attempt_id=fa039bc3-b593-4127-a0e1-002d9efa86e1)

Attempted: valgrind

Partial log (click to expand)
```
gzipping man pages under /nix/store/sw0rik60sm37gj6izs40wkrid7zx2j4y-valgrind-3.14.0-man/share/man/
patching script interpreter paths in /nix/store/sw0rik60sm37gj6izs40wkrid7zx2j4y-valgrind-3.14.0-man
checking for references to /build/ in /nix/store/sw0rik60sm37gj6izs40wkrid7zx2j4y-valgrind-3.14.0-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/kmbzkkm8rf62csd35ckk1vg3f3b56j79-valgrind-3.14.0-doc
patching script interpreter paths in /nix/store/kmbzkkm8rf62csd35ckk1vg3f3b56j79-valgrind-3.14.0-doc
checking for references to /build/ in /nix/store/kmbzkkm8rf62csd35ckk1vg3f3b56j79-valgrind-3.14.0-doc...
shrinking RPATHs of ELF executables and libraries in /nix/store/wdmzjz5wz14vb4mw24wlsclqzyhxsw3d-valgrind-3.14.0-debug
patching script interpreter paths in /nix/store/wdmzjz5wz14vb4mw24wlsclqzyhxsw3d-valgrind-3.14.0-debug
checking for references to /build/ in /nix/store/wdmzjz5wz14vb4mw24wlsclqzyhxsw3d-valgrind-3.14.0-debug...
/nix/store/rmzzzsbbgav3xj5hlk3rjf8fx6249dsk-valgrind-3.14.0
```
