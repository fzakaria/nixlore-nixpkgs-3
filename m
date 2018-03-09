From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gzdoom: 3.1.0 -> 3.2.5
Date: Fri, 09 Mar 2018 02:16:52 +0000
Message-ID: <36592.c371691409@nixpkgs.nixlore.dev>
In-Reply-To: <36592@nixpkgs.nixlore.dev>
References: <36592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36592#issuecomment-371691409
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36592&attempt_id=521a9e53-4b9f-46b2-a4fa-9d8b29ae6122)

Partial log (click to expand)
```
/build/source/build/gzdoom.pk3 contains 671 files (updated 671)
[100%] Built target gzdoom_pk3
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/pp4k92g17akg4gzkrmlx0qfsswax7046-gzdoom-3.2.5
shrinking /nix/store/pp4k92g17akg4gzkrmlx0qfsswax7046-gzdoom-3.2.5/lib/gzdoom/gzdoom
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/pp4k92g17akg4gzkrmlx0qfsswax7046-gzdoom-3.2.5/lib  /nix/store/pp4k92g17akg4gzkrmlx0qfsswax7046-gzdoom-3.2.5/bin
patching script interpreter paths in /nix/store/pp4k92g17akg4gzkrmlx0qfsswax7046-gzdoom-3.2.5
checking for references to /build in /nix/store/pp4k92g17akg4gzkrmlx0qfsswax7046-gzdoom-3.2.5...
```
