From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gmsh: 4.0.2 -> 4.0.4
Date: Wed, 14 Nov 2018 11:13:18 +0000
Message-ID: <50101.c438626810@nixpkgs.nixlore.dev>
In-Reply-To: <50101@nixpkgs.nixlore.dev>
References: <50101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50101#issuecomment-438626810
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50101&attempt_id=d2b3a9f3-2190-4d8e-a7dc-b6e4aed02879)

Attempted: gmsh

Partial log (click to expand)
```
-- Installing: /nix/store/44rsilavslh6ra7m9wawyccx6lr5wry0-gmsh-4.0.4/share/doc/gmsh/demos/struct/struct.geo
-- Installing: /nix/store/44rsilavslh6ra7m9wawyccx6lr5wry0-gmsh-4.0.4/share/man/man1/gmsh.1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/44rsilavslh6ra7m9wawyccx6lr5wry0-gmsh-4.0.4
shrinking /nix/store/44rsilavslh6ra7m9wawyccx6lr5wry0-gmsh-4.0.4/bin/gmsh
gzipping man pages under /nix/store/44rsilavslh6ra7m9wawyccx6lr5wry0-gmsh-4.0.4/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/44rsilavslh6ra7m9wawyccx6lr5wry0-gmsh-4.0.4/bin
patching script interpreter paths in /nix/store/44rsilavslh6ra7m9wawyccx6lr5wry0-gmsh-4.0.4
checking for references to /build in /nix/store/44rsilavslh6ra7m9wawyccx6lr5wry0-gmsh-4.0.4...
```
