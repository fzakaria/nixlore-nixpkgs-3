From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.mozo: 1.20.0 -> 1.20.1
Date: Thu, 28 Jun 2018 01:21:33 +0000
Message-ID: <42691.c400880447@nixpkgs.nixlore.dev>
In-Reply-To: <42691@nixpkgs.nixlore.dev>
References: <42691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42691#issuecomment-400880447
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42691&attempt_id=d0a9ba8d-ce96-4871-afdf-be7c62f14c74)

Attempted: mate.mozo

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
wrapping `/nix/store/i8ksqdhh5n0sc85vywha6l85irpdhiai-mozo-1.20.1/bin/mozo'...
shrinking RPATHs of ELF executables and libraries in /nix/store/i8ksqdhh5n0sc85vywha6l85irpdhiai-mozo-1.20.1
gzipping man pages under /nix/store/i8ksqdhh5n0sc85vywha6l85irpdhiai-mozo-1.20.1/share/man/
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/i8ksqdhh5n0sc85vywha6l85irpdhiai-mozo-1.20.1/lib  /nix/store/i8ksqdhh5n0sc85vywha6l85irpdhiai-mozo-1.20.1/bin
patching script interpreter paths in /nix/store/i8ksqdhh5n0sc85vywha6l85irpdhiai-mozo-1.20.1
checking for references to /build in /nix/store/i8ksqdhh5n0sc85vywha6l85irpdhiai-mozo-1.20.1...
/nix/store/i8ksqdhh5n0sc85vywha6l85irpdhiai-mozo-1.20.1
```
