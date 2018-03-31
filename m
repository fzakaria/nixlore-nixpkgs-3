From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libwacom: 0.28 -> 0.29
Date: Sat, 31 Mar 2018 12:26:48 +0000
Message-ID: <38212.c377689577@nixpkgs.nixlore.dev>
In-Reply-To: <38212@nixpkgs.nixlore.dev>
References: <38212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38212#issuecomment-377689577
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38212&attempt_id=dd263ebe-ea9c-4037-8949-87110fd318b1)

Attempted: libwacom

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/783xpm7gfpgnjcd86gwizjk71sn33d6z-libwacom-0.29
shrinking /nix/store/783xpm7gfpgnjcd86gwizjk71sn33d6z-libwacom-0.29/bin/libwacom-list-local-devices
shrinking /nix/store/783xpm7gfpgnjcd86gwizjk71sn33d6z-libwacom-0.29/lib/libwacom.so.2.6.1
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/783xpm7gfpgnjcd86gwizjk71sn33d6z-libwacom-0.29/lib  /nix/store/783xpm7gfpgnjcd86gwizjk71sn33d6z-libwacom-0.29/bin
patching script interpreter paths in /nix/store/783xpm7gfpgnjcd86gwizjk71sn33d6z-libwacom-0.29
checking for references to /build in /nix/store/783xpm7gfpgnjcd86gwizjk71sn33d6z-libwacom-0.29...
/nix/store/783xpm7gfpgnjcd86gwizjk71sn33d6z-libwacom-0.29
```
