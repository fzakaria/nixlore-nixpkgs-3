From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.libmateweather: 1.20.1 -> 1.21.0
Date: Sun, 08 Jul 2018 07:03:31 +0000
Message-ID: <43191.c403267493@nixpkgs.nixlore.dev>
In-Reply-To: <43191@nixpkgs.nixlore.dev>
References: <43191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43191#issuecomment-403267493
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43191&attempt_id=cfa71d4c-be4b-4436-9ed7-80468a683a6d)

Attempted: mate.libmateweather

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
Removing /nix/store/lkavir6887kmc84ymvhvm4981qyjxrkx-libmateweather-1.21.0/share/gtk-doc
rmdir: failed to remove '/nix/store/lkavir6887kmc84ymvhvm4981qyjxrkx-libmateweather-1.21.0/share': Directory not empty
shrinking RPATHs of ELF executables and libraries in /nix/store/lkavir6887kmc84ymvhvm4981qyjxrkx-libmateweather-1.21.0
shrinking /nix/store/lkavir6887kmc84ymvhvm4981qyjxrkx-libmateweather-1.21.0/lib/libmateweather.so.1.6.9
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/lkavir6887kmc84ymvhvm4981qyjxrkx-libmateweather-1.21.0/lib
patching script interpreter paths in /nix/store/lkavir6887kmc84ymvhvm4981qyjxrkx-libmateweather-1.21.0
checking for references to /build in /nix/store/lkavir6887kmc84ymvhvm4981qyjxrkx-libmateweather-1.21.0...
```
