From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] notmuch: 0.27 -> 0.28
Date: Sat, 13 Oct 2018 05:24:17 +0000
Message-ID: <48303.c429512588@nixpkgs.nixlore.dev>
In-Reply-To: <48303@nixpkgs.nixlore.dev>
References: <48303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48303#issuecomment-429512588
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48303&attempt_id=34b11620-6e83-40fe-90b7-650a2d9d5d15)

Attempted: notmuch

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/mji3yfl10ifypc0y6zcl4qw9sv72dgmp-notmuch-0.28
shrinking /nix/store/mji3yfl10ifypc0y6zcl4qw9sv72dgmp-notmuch-0.28/lib/libnotmuch.so.5.2.0
shrinking /nix/store/mji3yfl10ifypc0y6zcl4qw9sv72dgmp-notmuch-0.28/bin/notmuch
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/mji3yfl10ifypc0y6zcl4qw9sv72dgmp-notmuch-0.28/lib  /nix/store/mji3yfl10ifypc0y6zcl4qw9sv72dgmp-notmuch-0.28/bin
patching script interpreter paths in /nix/store/mji3yfl10ifypc0y6zcl4qw9sv72dgmp-notmuch-0.28
checking for references to /build in /nix/store/mji3yfl10ifypc0y6zcl4qw9sv72dgmp-notmuch-0.28...
/nix/store/mji3yfl10ifypc0y6zcl4qw9sv72dgmp-notmuch-0.28
```
