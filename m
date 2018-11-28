From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librepcb: 20181031 -> 0.1.0
Date: Wed, 28 Nov 2018 07:12:51 +0000
Message-ID: <51087.c442343642@nixpkgs.nixlore.dev>
In-Reply-To: <51087@nixpkgs.nixlore.dev>
References: <51087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51087#issuecomment-442343642
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51087&attempt_id=30c6118d-4d5e-40b3-af0d-8ab3f3ea9a28)

Attempted: librepcb

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/8i7c6blcpbifamycj0qh5rj9bbyms5vp-librepcb-0.1.0
shrinking /nix/store/8i7c6blcpbifamycj0qh5rj9bbyms5vp-librepcb-0.1.0/bin/librepcb
shrinking /nix/store/8i7c6blcpbifamycj0qh5rj9bbyms5vp-librepcb-0.1.0/bin/librepcb-cli
strip is /nix/store/n4hb93w6j076xcjw5pm09rdmc09s075b-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8i7c6blcpbifamycj0qh5rj9bbyms5vp-librepcb-0.1.0/bin
patching script interpreter paths in /nix/store/8i7c6blcpbifamycj0qh5rj9bbyms5vp-librepcb-0.1.0
checking for references to /build in /nix/store/8i7c6blcpbifamycj0qh5rj9bbyms5vp-librepcb-0.1.0...
postPatchMkspecs
postPatchMkspecs
/nix/store/8i7c6blcpbifamycj0qh5rj9bbyms5vp-librepcb-0.1.0
```
