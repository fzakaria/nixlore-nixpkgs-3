From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlitebrowser: fix build
Date: Wed, 04 Jul 2018 22:21:56 +0000
Message-ID: <43047.c402566626@nixpkgs.nixlore.dev>
In-Reply-To: <43047@nixpkgs.nixlore.dev>
References: <43047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43047#issuecomment-402566626
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43047&attempt_id=e5152a86-3b90-489a-89bb-b9ab760e8399)

Attempted: sqlitebrowser

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/r53p4lkbas5j5spkvi44jhc13x4lnrxi-sqlitebrowser-3.10.1
shrinking /nix/store/r53p4lkbas5j5spkvi44jhc13x4lnrxi-sqlitebrowser-3.10.1/bin/sqlitebrowser
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/r53p4lkbas5j5spkvi44jhc13x4lnrxi-sqlitebrowser-3.10.1/bin
patching script interpreter paths in /nix/store/r53p4lkbas5j5spkvi44jhc13x4lnrxi-sqlitebrowser-3.10.1
checking for references to /build in /nix/store/r53p4lkbas5j5spkvi44jhc13x4lnrxi-sqlitebrowser-3.10.1...
postPatchMkspecs
postPatchMkspecs
/nix/store/r53p4lkbas5j5spkvi44jhc13x4lnrxi-sqlitebrowser-3.10.1
```
