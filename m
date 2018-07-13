From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arangodb: 3.3.11 -> 3.3.12
Date: Fri, 13 Jul 2018 14:16:26 +0000
Message-ID: <43485.c404846403@nixpkgs.nixlore.dev>
In-Reply-To: <43485@nixpkgs.nixlore.dev>
References: <43485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43485#issuecomment-404846403
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43485&attempt_id=6b742f1c-c50d-4bc2-a060-7885565c274b)

Attempted: arangodb

Partial log (click to expand)
```
shrinking /nix/store/hywpdzpqlf7qjbzbk2yalxfmmxp3d87i-arangodb-3.3.12/bin/arangoexport
shrinking /nix/store/hywpdzpqlf7qjbzbk2yalxfmmxp3d87i-arangodb-3.3.12/bin/arangodump
shrinking /nix/store/hywpdzpqlf7qjbzbk2yalxfmmxp3d87i-arangodb-3.3.12/bin/arangobench
gzipping man pages under /nix/store/hywpdzpqlf7qjbzbk2yalxfmmxp3d87i-arangodb-3.3.12/share/man/
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hywpdzpqlf7qjbzbk2yalxfmmxp3d87i-arangodb-3.3.12/bin  /nix/store/hywpdzpqlf7qjbzbk2yalxfmmxp3d87i-arangodb-3.3.12/sbin
patching script interpreter paths in /nix/store/hywpdzpqlf7qjbzbk2yalxfmmxp3d87i-arangodb-3.3.12
checking for references to /build in /nix/store/hywpdzpqlf7qjbzbk2yalxfmmxp3d87i-arangodb-3.3.12...
moving /nix/store/hywpdzpqlf7qjbzbk2yalxfmmxp3d87i-arangodb-3.3.12/sbin/* to /nix/store/hywpdzpqlf7qjbzbk2yalxfmmxp3d87i-arangodb-3.3.12/bin
/nix/store/hywpdzpqlf7qjbzbk2yalxfmmxp3d87i-arangodb-3.3.12
```
