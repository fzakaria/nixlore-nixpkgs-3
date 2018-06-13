From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: fix substitution of /bin/rm
Date: Wed, 13 Jun 2018 16:00:42 +0000
Message-ID: <41930.c396992510@nixpkgs.nixlore.dev>
In-Reply-To: <41930@nixpkgs.nixlore.dev>
References: <41930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41930#issuecomment-396992510
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41930&attempt_id=60929268-97be-441e-ab80-ac1b9137764f)

Attempted: zfs

Partial log (click to expand)
```
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1bh15z1h313sq87jr0rjv4acgiabx41s-zfs-user-0.7.9-lib/lib
patching script interpreter paths in /nix/store/1bh15z1h313sq87jr0rjv4acgiabx41s-zfs-user-0.7.9-lib
checking for references to /build in /nix/store/1bh15z1h313sq87jr0rjv4acgiabx41s-zfs-user-0.7.9-lib...
shrinking RPATHs of ELF executables and libraries in /nix/store/4ia3xvinmck6d8qd1by4cjd60fxl4gbg-zfs-user-0.7.9-dev
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4ia3xvinmck6d8qd1by4cjd60fxl4gbg-zfs-user-0.7.9-dev/lib
patching script interpreter paths in /nix/store/4ia3xvinmck6d8qd1by4cjd60fxl4gbg-zfs-user-0.7.9-dev
checking for references to /build in /nix/store/4ia3xvinmck6d8qd1by4cjd60fxl4gbg-zfs-user-0.7.9-dev...
/nix/store/jg2ppsywl9qs3cgphmp44x635bak854g-zfs-user-0.7.9
```
