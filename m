From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] znapzend: 0.17.0 -> 0.18.0
Date: Tue, 17 Apr 2018 02:34:58 +0000
Message-ID: <39029.c381812439@nixpkgs.nixlore.dev>
In-Reply-To: <39029@nixpkgs.nixlore.dev>
References: <39029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39029#issuecomment-381812439
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39029&attempt_id=e40460b7-ed1d-4fb4-993a-f22394de9ddd)

Attempted: znapzend

Partial log (click to expand)
```
make[2]: Leaving directory '/build/source'
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/i652pzxzq638dglzqh7p7afp9dilnfsy-znapzend-0.18.0
gzipping man pages under /nix/store/i652pzxzq638dglzqh7p7afp9dilnfsy-znapzend-0.18.0/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/i652pzxzq638dglzqh7p7afp9dilnfsy-znapzend-0.18.0/lib  /nix/store/i652pzxzq638dglzqh7p7afp9dilnfsy-znapzend-0.18.0/bin
patching script interpreter paths in /nix/store/i652pzxzq638dglzqh7p7afp9dilnfsy-znapzend-0.18.0
checking for references to /build in /nix/store/i652pzxzq638dglzqh7p7afp9dilnfsy-znapzend-0.18.0...
/nix/store/i652pzxzq638dglzqh7p7afp9dilnfsy-znapzend-0.18.0
```
