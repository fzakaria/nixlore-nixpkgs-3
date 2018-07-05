From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.eom: 1.20.1 -> 1.21.0
Date: Thu, 05 Jul 2018 17:22:32 +0000
Message-ID: <43028.c402794533@nixpkgs.nixlore.dev>
In-Reply-To: <43028@nixpkgs.nixlore.dev>
References: <43028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43028#issuecomment-402794533
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43028&attempt_id=581fd06c-8aaf-4669-a262-6a932ac318b6)

Attempted: mate.eom

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/jr97j2m2w02wckazq9gf7v3w7gz9xvhz-eom-1.21.0
shrinking /nix/store/jr97j2m2w02wckazq9gf7v3w7gz9xvhz-eom-1.21.0/bin/.eom-wrapped
shrinking /nix/store/jr97j2m2w02wckazq9gf7v3w7gz9xvhz-eom-1.21.0/lib/eom/plugins/libreload.so
shrinking /nix/store/jr97j2m2w02wckazq9gf7v3w7gz9xvhz-eom-1.21.0/lib/eom/plugins/libfullscreen.so
shrinking /nix/store/jr97j2m2w02wckazq9gf7v3w7gz9xvhz-eom-1.21.0/lib/eom/plugins/libstatusbar-date.so
gzipping man pages under /nix/store/jr97j2m2w02wckazq9gf7v3w7gz9xvhz-eom-1.21.0/share/man/
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jr97j2m2w02wckazq9gf7v3w7gz9xvhz-eom-1.21.0/lib  /nix/store/jr97j2m2w02wckazq9gf7v3w7gz9xvhz-eom-1.21.0/bin
patching script interpreter paths in /nix/store/jr97j2m2w02wckazq9gf7v3w7gz9xvhz-eom-1.21.0
checking for references to /build in /nix/store/jr97j2m2w02wckazq9gf7v3w7gz9xvhz-eom-1.21.0...
```
