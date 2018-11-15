From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] umlet: 14.2 -> 14.3
Date: Thu, 15 Nov 2018 12:27:25 +0000
Message-ID: <50391.c439023549@nixpkgs.nixlore.dev>
In-Reply-To: <50391@nixpkgs.nixlore.dev>
References: <50391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50391#issuecomment-439023549
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50391&attempt_id=c80f0358-840d-4a4e-a355-2c90f317a8b6)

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
