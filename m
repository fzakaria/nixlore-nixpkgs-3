From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openlibm: 0.5.5 -> 0.6.0
Date: Sun, 24 Jun 2018 02:02:06 +0000
Message-ID: <42471.c399723236@nixpkgs.nixlore.dev>
In-Reply-To: <42471@nixpkgs.nixlore.dev>
References: <42471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42471#issuecomment-399723236
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42471&attempt_id=0f0b7c04-6ba2-49be-90a5-274a8d5caf5e)

Attempted: openlibm

Partial log (click to expand)
```
cp -RpP -f include/*.h /nix/store/rf7a95zr9fg20rb80nsiffkk65pg4kvx-openlibm-0.6.0/include/openlibm
cp -RpP -f src/*.h /nix/store/rf7a95zr9fg20rb80nsiffkk65pg4kvx-openlibm-0.6.0/include/openlibm
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/rf7a95zr9fg20rb80nsiffkk65pg4kvx-openlibm-0.6.0
shrinking /nix/store/rf7a95zr9fg20rb80nsiffkk65pg4kvx-openlibm-0.6.0/lib/libopenlibm.so.2.5
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rf7a95zr9fg20rb80nsiffkk65pg4kvx-openlibm-0.6.0/lib
patching script interpreter paths in /nix/store/rf7a95zr9fg20rb80nsiffkk65pg4kvx-openlibm-0.6.0
checking for references to /build in /nix/store/rf7a95zr9fg20rb80nsiffkk65pg4kvx-openlibm-0.6.0...
/nix/store/rf7a95zr9fg20rb80nsiffkk65pg4kvx-openlibm-0.6.0
```
