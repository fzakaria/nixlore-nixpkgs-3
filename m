From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Introduce hardware/bladeRF module
Date: Sat, 06 Oct 2018 03:40:17 +0000
Message-ID: <47297.c427542784@nixpkgs.nixlore.dev>
In-Reply-To: <47297@nixpkgs.nixlore.dev>
References: <47297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47297#issuecomment-427542784
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47297&attempt_id=bb8e5fd4-65bf-45db-92ce-42bea4e2ba6f)

Attempted: libbladeRF

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/0f7qn62iizqqag239ygwfv9xid325g8l-libbladeRF-2.0.2
shrinking /nix/store/0f7qn62iizqqag239ygwfv9xid325g8l-libbladeRF-2.0.2/lib/libbladeRF.so.2
shrinking /nix/store/0f7qn62iizqqag239ygwfv9xid325g8l-libbladeRF-2.0.2/bin/bladeRF-cli
shrinking /nix/store/0f7qn62iizqqag239ygwfv9xid325g8l-libbladeRF-2.0.2/bin/bladeRF-fsk
gzipping man pages under /nix/store/0f7qn62iizqqag239ygwfv9xid325g8l-libbladeRF-2.0.2/share/man/
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0f7qn62iizqqag239ygwfv9xid325g8l-libbladeRF-2.0.2/lib  /nix/store/0f7qn62iizqqag239ygwfv9xid325g8l-libbladeRF-2.0.2/bin
patching script interpreter paths in /nix/store/0f7qn62iizqqag239ygwfv9xid325g8l-libbladeRF-2.0.2
checking for references to /build in /nix/store/0f7qn62iizqqag239ygwfv9xid325g8l-libbladeRF-2.0.2...
/nix/store/0f7qn62iizqqag239ygwfv9xid325g8l-libbladeRF-2.0.2
```
