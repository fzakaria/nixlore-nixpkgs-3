From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libressl_2_8: 2.8.0 -> 2.8.1
Date: Wed, 03 Oct 2018 15:22:20 +0000
Message-ID: <47769.c426678118@nixpkgs.nixlore.dev>
In-Reply-To: <47769@nixpkgs.nixlore.dev>
References: <47769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47769#issuecomment-426678118
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47769&attempt_id=25189cbb-f757-40aa-b195-f2e0a73ce0d7)

Attempted: libressl_2_8

Partial log (click to expand)
```
gzipping man pages under /nix/store/kyr5y7rv9pdbi98qf8d28qz3nlnyp4xw-libressl-2.8.1-man/share/man/
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/kyr5y7rv9pdbi98qf8d28qz3nlnyp4xw-libressl-2.8.1-man
checking for references to /build in /nix/store/kyr5y7rv9pdbi98qf8d28qz3nlnyp4xw-libressl-2.8.1-man...
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
Moving /nix/store/5w2ls3f7vnpblxx9z0g9s2lgi0jmlnv5-libressl-2.8.1-bin/bin/nc to /nix/store/69fj97pwlrfah2lx5rng8k975rmkc5nx-libressl-2.8.1-nc/bin/nc
rmdir: failed to remove '/nix/store/5w2ls3f7vnpblxx9z0g9s2lgi0jmlnv5-libressl-2.8.1-bin/bin': Directory not empty
Moving /nix/store/kyr5y7rv9pdbi98qf8d28qz3nlnyp4xw-libressl-2.8.1-man/share/man/man1/nc.1.gz to /nix/store/69fj97pwlrfah2lx5rng8k975rmkc5nx-libressl-2.8.1-nc/share/man/man1/nc.1.gz
rmdir: failed to remove '/nix/store/kyr5y7rv9pdbi98qf8d28qz3nlnyp4xw-libressl-2.8.1-man/share/man/man1': Directory not empty
/nix/store/5w2ls3f7vnpblxx9z0g9s2lgi0jmlnv5-libressl-2.8.1-bin
```
