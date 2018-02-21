From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abcm2ps: 8.13.19 -> 8.13.20
Date: Wed, 21 Feb 2018 23:47:10 +0000
Message-ID: <35302.c367517664@nixpkgs.nixlore.dev>
In-Reply-To: <35302@nixpkgs.nixlore.dev>
References: <35302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35302#issuecomment-367517664
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35302&attempt_id=fbab0b4f-954e-4b85-8dbc-a4f7d5a54d59)

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
moving /nix/store/k57m5mbnrdpaz6h6mfazdasfdnscr992-abcm2ps-8.13.20/doc to /nix/store/k57m5mbnrdpaz6h6mfazdasfdnscr992-abcm2ps-8.13.20/share/doc
shrinking RPATHs of ELF executables and libraries in /nix/store/k57m5mbnrdpaz6h6mfazdasfdnscr992-abcm2ps-8.13.20
shrinking /nix/store/k57m5mbnrdpaz6h6mfazdasfdnscr992-abcm2ps-8.13.20/bin/abcm2ps
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/k57m5mbnrdpaz6h6mfazdasfdnscr992-abcm2ps-8.13.20/bin
patching script interpreter paths in /nix/store/k57m5mbnrdpaz6h6mfazdasfdnscr992-abcm2ps-8.13.20
checking for references to /build in /nix/store/k57m5mbnrdpaz6h6mfazdasfdnscr992-abcm2ps-8.13.20...
/nix/store/k57m5mbnrdpaz6h6mfazdasfdnscr992-abcm2ps-8.13.20
```
