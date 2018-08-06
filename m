From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gwyddion, ripser: fix derivation name
Date: Mon, 06 Aug 2018 23:08:37 +0000
Message-ID: <44577.c410880807@nixpkgs.nixlore.dev>
In-Reply-To: <44577@nixpkgs.nixlore.dev>
References: <44577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44577#issuecomment-410880807
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44577&attempt_id=d1534546-4dbc-4692-920c-07c352ed2f16)

Attempted: gwyddion, ripser

Partial log (click to expand)
```
building
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/8j5h7vrva63jzkv4v7j55fyp15izcvnz-ripser-1.0
shrinking /nix/store/8j5h7vrva63jzkv4v7j55fyp15izcvnz-ripser-1.0/bin/ripser
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8j5h7vrva63jzkv4v7j55fyp15izcvnz-ripser-1.0/bin
patching script interpreter paths in /nix/store/8j5h7vrva63jzkv4v7j55fyp15izcvnz-ripser-1.0
checking for references to /build in /nix/store/8j5h7vrva63jzkv4v7j55fyp15izcvnz-ripser-1.0...
error: build of '/nix/store/v33g415cxy0nz6z1na0348wlklj9nxag-gwyddion-2.48.drv' failed
```
