From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nasm: set -Wno-error=attributes for gcc8
Date: Sun, 13 May 2018 11:12:01 +0000
Message-ID: <40431.c388619050@nixpkgs.nixlore.dev>
In-Reply-To: <40431@nixpkgs.nixlore.dev>
References: <40431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40431#issuecomment-388619050
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40431&attempt_id=cc43b57f-4a72-4346-bae7-7fe03a73d8e1)

Attempted: nasm

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/qp2kna32dyya1r89kj0niqr6adxyfb2f-nasm-2.13.03
shrinking /nix/store/qp2kna32dyya1r89kj0niqr6adxyfb2f-nasm-2.13.03/bin/nasm
shrinking /nix/store/qp2kna32dyya1r89kj0niqr6adxyfb2f-nasm-2.13.03/bin/ndisasm
gzipping man pages under /nix/store/qp2kna32dyya1r89kj0niqr6adxyfb2f-nasm-2.13.03/share/man/
strip is /nix/store/85wqgd5aj4g57g1fsrnmdbq4mf1kz957-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/qp2kna32dyya1r89kj0niqr6adxyfb2f-nasm-2.13.03/bin
patching script interpreter paths in /nix/store/qp2kna32dyya1r89kj0niqr6adxyfb2f-nasm-2.13.03
checking for references to /build in /nix/store/qp2kna32dyya1r89kj0niqr6adxyfb2f-nasm-2.13.03...
/nix/store/qp2kna32dyya1r89kj0niqr6adxyfb2f-nasm-2.13.03
```
