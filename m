From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] deepin: add meta package for the Deepin Desktop Environment (DDE)
Date: Sat, 03 Mar 2018 18:05:58 +0000
Message-ID: <36163.c370167532@nixpkgs.nixlore.dev>
In-Reply-To: <36163@nixpkgs.nixlore.dev>
References: <36163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36163#issuecomment-370167532
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36163&attempt_id=2228c74d-40e2-4f1d-851c-2c03f36a4329)

Partial log (click to expand)
```
-- Installing: /nix/store/40alb77w4jqv5kyh3h7yl919vx9pvbpg-deepin-terminal-2.9.2/share/applications/deepin-terminal.desktop
glibPreFixupPhase
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/40alb77w4jqv5kyh3h7yl919vx9pvbpg-deepin-terminal-2.9.2
shrinking /nix/store/40alb77w4jqv5kyh3h7yl919vx9pvbpg-deepin-terminal-2.9.2/bin/deepin-terminal
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/40alb77w4jqv5kyh3h7yl919vx9pvbpg-deepin-terminal-2.9.2/lib  /nix/store/40alb77w4jqv5kyh3h7yl919vx9pvbpg-deepin-terminal-2.9.2/bin
patching script interpreter paths in /nix/store/40alb77w4jqv5kyh3h7yl919vx9pvbpg-deepin-terminal-2.9.2
checking for references to /build in /nix/store/40alb77w4jqv5kyh3h7yl919vx9pvbpg-deepin-terminal-2.9.2...
```
