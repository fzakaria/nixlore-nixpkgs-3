From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpoly: 0.1.5 -> 0.1.7 (noop), cleanup a bit to modern style
Date: Thu, 12 Jul 2018 22:25:23 +0000
Message-ID: <43441.c404669757@nixpkgs.nixlore.dev>
In-Reply-To: <43441@nixpkgs.nixlore.dev>
References: <43441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43441#issuecomment-404669757
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43441&attempt_id=51973893-0070-4202-a78a-a72bde37422b)

Attempted: libpoly

Partial log (click to expand)
```
-- Installing: /nix/store/xy5fg4d5y727wx6v48qqp46qcm7qmzvv-libpoly-0.1.7/include/poly/variable_order.h
-- Installing: /nix/store/xy5fg4d5y727wx6v48qqp46qcm7qmzvv-libpoly-0.1.7/include/poly/version.h
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/xy5fg4d5y727wx6v48qqp46qcm7qmzvv-libpoly-0.1.7
shrinking /nix/store/xy5fg4d5y727wx6v48qqp46qcm7qmzvv-libpoly-0.1.7/lib/libpoly.so.0.1.7
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xy5fg4d5y727wx6v48qqp46qcm7qmzvv-libpoly-0.1.7/lib
patching script interpreter paths in /nix/store/xy5fg4d5y727wx6v48qqp46qcm7qmzvv-libpoly-0.1.7
checking for references to /build in /nix/store/xy5fg4d5y727wx6v48qqp46qcm7qmzvv-libpoly-0.1.7...
/nix/store/xy5fg4d5y727wx6v48qqp46qcm7qmzvv-libpoly-0.1.7
```
