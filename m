From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpoly: 0.1.4 -> 0.1.5
Date: Wed, 11 Jul 2018 09:45:34 +0000
Message-ID: <43333.c404110414@nixpkgs.nixlore.dev>
In-Reply-To: <43333@nixpkgs.nixlore.dev>
References: <43333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43333#issuecomment-404110414
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43333&attempt_id=9605cb8c-4c66-4a26-85ac-14efdefb188d)

Attempted: libpoly

Partial log (click to expand)
```
-- Installing: /nix/store/ghl7jgvdl45c4n7y3aw1pvfqf9fbnhgx-libpoly-0.1.5/include/poly/variable_order.h
-- Installing: /nix/store/ghl7jgvdl45c4n7y3aw1pvfqf9fbnhgx-libpoly-0.1.5/include/poly/version.h
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ghl7jgvdl45c4n7y3aw1pvfqf9fbnhgx-libpoly-0.1.5
shrinking /nix/store/ghl7jgvdl45c4n7y3aw1pvfqf9fbnhgx-libpoly-0.1.5/lib/libpoly.so.0.1.5
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ghl7jgvdl45c4n7y3aw1pvfqf9fbnhgx-libpoly-0.1.5/lib
patching script interpreter paths in /nix/store/ghl7jgvdl45c4n7y3aw1pvfqf9fbnhgx-libpoly-0.1.5
checking for references to /build in /nix/store/ghl7jgvdl45c4n7y3aw1pvfqf9fbnhgx-libpoly-0.1.5...
/nix/store/ghl7jgvdl45c4n7y3aw1pvfqf9fbnhgx-libpoly-0.1.5
```
