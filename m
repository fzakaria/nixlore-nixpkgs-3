From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alembic: 1.7.8 -> 1.7.9
Date: Tue, 25 Sep 2018 15:30:42 +0000
Message-ID: <47333.c424391016@nixpkgs.nixlore.dev>
In-Reply-To: <47333@nixpkgs.nixlore.dev>
References: <47333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47333#issuecomment-424391016
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47333&attempt_id=0f3a70da-100b-4be6-bf81-8e7a1e364510)

Attempted: alembic

Partial log (click to expand)
```
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/xlbqjzhnhry8gcqz0vq7mmcp0q7dgx21-alembic-1.7.9
checking for references to /build in /nix/store/xlbqjzhnhry8gcqz0vq7mmcp0q7dgx21-alembic-1.7.9...
shrinking RPATHs of ELF executables and libraries in /nix/store/l835h38sy6acg0cd4smk2hn15hy4yfl2-alembic-1.7.9-lib
shrinking /nix/store/l835h38sy6acg0cd4smk2hn15hy4yfl2-alembic-1.7.9-lib/lib/libAlembic.so.1.7.9
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/l835h38sy6acg0cd4smk2hn15hy4yfl2-alembic-1.7.9-lib/lib
patching script interpreter paths in /nix/store/l835h38sy6acg0cd4smk2hn15hy4yfl2-alembic-1.7.9-lib
checking for references to /build in /nix/store/l835h38sy6acg0cd4smk2hn15hy4yfl2-alembic-1.7.9-lib...
/nix/store/60awg42pnwr27cqilv5dzb1fj94axi0x-alembic-1.7.9-bin
```
