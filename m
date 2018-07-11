From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shairport-sync: 3.1.7 -> 3.2
Date: Wed, 11 Jul 2018 05:21:21 +0000
Message-ID: <43323.c404048417@nixpkgs.nixlore.dev>
In-Reply-To: <43323@nixpkgs.nixlore.dev>
References: <43323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43323#issuecomment-404048417
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43323&attempt_id=1ac0f43f-6f22-4c1d-9576-ab445cd588d4)

Attempted: shairport-sync

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/y95c6g6dci90bbhxdy88k4r4596qc0di-shairport-sync-3.2
shrinking /nix/store/y95c6g6dci90bbhxdy88k4r4596qc0di-shairport-sync-3.2/bin/shairport-sync
gzipping man pages under /nix/store/y95c6g6dci90bbhxdy88k4r4596qc0di-shairport-sync-3.2/share/man/
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/y95c6g6dci90bbhxdy88k4r4596qc0di-shairport-sync-3.2/bin
patching script interpreter paths in /nix/store/y95c6g6dci90bbhxdy88k4r4596qc0di-shairport-sync-3.2
checking for references to /build in /nix/store/y95c6g6dci90bbhxdy88k4r4596qc0di-shairport-sync-3.2...
/nix/store/y95c6g6dci90bbhxdy88k4r4596qc0di-shairport-sync-3.2
```
