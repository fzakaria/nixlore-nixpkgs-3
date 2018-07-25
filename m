From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcl: boost167 compatibility
Date: Wed, 25 Jul 2018 13:30:01 +0000
Message-ID: <43687.c407754439@nixpkgs.nixlore.dev>
In-Reply-To: <43687@nixpkgs.nixlore.dev>
References: <43687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43687#issuecomment-407754439
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43687&attempt_id=13346e30-9558-42d2-8682-f4c6fb306640)

Attempted: pcl

Partial log (click to expand)
```
shrinking /nix/store/jx6j2i1hkbiry0v7zjv627dn5ffm044b-pcl-1.8.1/lib/libpcl_io.so.1.8.1
shrinking /nix/store/jx6j2i1hkbiry0v7zjv627dn5ffm044b-pcl-1.8.1/lib/libpcl_io_ply.so.1.8.1
shrinking /nix/store/jx6j2i1hkbiry0v7zjv627dn5ffm044b-pcl-1.8.1/lib/libpcl_octree.so.1.8.1
shrinking /nix/store/jx6j2i1hkbiry0v7zjv627dn5ffm044b-pcl-1.8.1/lib/libpcl_common.so.1.8.1
strip is /nix/store/a245zacjzf3qw0davhvlfarihcy2yyrc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jx6j2i1hkbiry0v7zjv627dn5ffm044b-pcl-1.8.1/lib  /nix/store/jx6j2i1hkbiry0v7zjv627dn5ffm044b-pcl-1.8.1/bin
patching script interpreter paths in /nix/store/jx6j2i1hkbiry0v7zjv627dn5ffm044b-pcl-1.8.1
checking for references to /build in /nix/store/jx6j2i1hkbiry0v7zjv627dn5ffm044b-pcl-1.8.1...
postPatchMkspecs
/nix/store/jx6j2i1hkbiry0v7zjv627dn5ffm044b-pcl-1.8.1
```
