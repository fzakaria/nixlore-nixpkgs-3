From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] notmuch: 0.27 -> 0.28
Date: Sat, 13 Oct 2018 05:39:50 +0000
Message-ID: <48303.c429513267@nixpkgs.nixlore.dev>
In-Reply-To: <48303@nixpkgs.nixlore.dev>
References: <48303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48303#issuecomment-429513267
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48303&attempt_id=6b1c07a6-0989-4fa6-a154-379a65caa42b)

Attempted: notmuch

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/jwxxb3bb4hvcwil70h9rpa3hd1swi392-notmuch-0.28
shrinking /nix/store/jwxxb3bb4hvcwil70h9rpa3hd1swi392-notmuch-0.28/lib/libnotmuch.so.5.2.0
shrinking /nix/store/jwxxb3bb4hvcwil70h9rpa3hd1swi392-notmuch-0.28/bin/notmuch
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jwxxb3bb4hvcwil70h9rpa3hd1swi392-notmuch-0.28/lib  /nix/store/jwxxb3bb4hvcwil70h9rpa3hd1swi392-notmuch-0.28/bin
patching script interpreter paths in /nix/store/jwxxb3bb4hvcwil70h9rpa3hd1swi392-notmuch-0.28
checking for references to /build in /nix/store/jwxxb3bb4hvcwil70h9rpa3hd1swi392-notmuch-0.28...
/nix/store/jwxxb3bb4hvcwil70h9rpa3hd1swi392-notmuch-0.28
```
