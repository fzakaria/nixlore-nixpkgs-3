From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tambura: init at 1.0
Date: Mon, 08 Oct 2018 18:51:16 +0000
Message-ID: <47840.c427941805@nixpkgs.nixlore.dev>
In-Reply-To: <47840@nixpkgs.nixlore.dev>
References: <47840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47840#issuecomment-427941805
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47840&attempt_id=9b9975af-e176-4690-bb4a-7be467542142)

Attempted: tambura

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/0pqz1bwz85y0xnapl6vpxbyq7d7xznl1-Tambura-1.0
shrinking /nix/store/0pqz1bwz85y0xnapl6vpxbyq7d7xznl1-Tambura-1.0/lib/lv2/Tambura.lv2/Tamburaui.so
shrinking /nix/store/0pqz1bwz85y0xnapl6vpxbyq7d7xznl1-Tambura-1.0/lib/lv2/Tambura.lv2/Tambura.so
shrinking /nix/store/0pqz1bwz85y0xnapl6vpxbyq7d7xznl1-Tambura-1.0/bin/Tambura
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0pqz1bwz85y0xnapl6vpxbyq7d7xznl1-Tambura-1.0/lib  /nix/store/0pqz1bwz85y0xnapl6vpxbyq7d7xznl1-Tambura-1.0/bin
patching script interpreter paths in /nix/store/0pqz1bwz85y0xnapl6vpxbyq7d7xznl1-Tambura-1.0
checking for references to /build in /nix/store/0pqz1bwz85y0xnapl6vpxbyq7d7xznl1-Tambura-1.0...
/nix/store/0pqz1bwz85y0xnapl6vpxbyq7d7xznl1-Tambura-1.0
```
