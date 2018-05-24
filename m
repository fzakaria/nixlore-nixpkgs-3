From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nheko: 0.4.0 -> 0.4.1
Date: Thu, 24 May 2018 15:56:38 +0000
Message-ID: <41030.c391767104@nixpkgs.nixlore.dev>
In-Reply-To: <41030@nixpkgs.nixlore.dev>
References: <41030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41030#issuecomment-391767104
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41030&attempt_id=89e581a1-8563-459c-96ed-787cb98cea32)

Attempted: nheko

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/hav02kkzljx1qw03jr2rlqw7cbj5n6gw-nheko-0.4.1
shrinking /nix/store/hav02kkzljx1qw03jr2rlqw7cbj5n6gw-nheko-0.4.1/bin/nheko
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hav02kkzljx1qw03jr2rlqw7cbj5n6gw-nheko-0.4.1/bin
patching script interpreter paths in /nix/store/hav02kkzljx1qw03jr2rlqw7cbj5n6gw-nheko-0.4.1
checking for references to /build in /nix/store/hav02kkzljx1qw03jr2rlqw7cbj5n6gw-nheko-0.4.1...
postPatchMkspecs
/nix/store/hav02kkzljx1qw03jr2rlqw7cbj5n6gw-nheko-0.4.1
```
