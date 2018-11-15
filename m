From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] umlet: 14.2 -> 14.3
Date: Thu, 15 Nov 2018 10:08:01 +0000
Message-ID: <50391.c438986848@nixpkgs.nixlore.dev>
In-Reply-To: <50391@nixpkgs.nixlore.dev>
References: <50391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50391#issuecomment-438986848
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50391&attempt_id=b8f5fac6-ab61-496c-9d2d-19425616a61d)

Attempted: umlet

Partial log (click to expand)
```
building
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/4mdd1x2q937lj5pg1krshp0vihran2sd-umlet-14.3.0
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4mdd1x2q937lj5pg1krshp0vihran2sd-umlet-14.3.0/lib  /nix/store/4mdd1x2q937lj5pg1krshp0vihran2sd-umlet-14.3.0/bin
patching script interpreter paths in /nix/store/4mdd1x2q937lj5pg1krshp0vihran2sd-umlet-14.3.0
checking for references to /build in /nix/store/4mdd1x2q937lj5pg1krshp0vihran2sd-umlet-14.3.0...
/nix/store/4mdd1x2q937lj5pg1krshp0vihran2sd-umlet-14.3.0
```
