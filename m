From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ii: 1.7 -> 1.8
Date: Tue, 27 Feb 2018 03:24:20 +0000
Message-ID: <35719.c368734683@nixpkgs.nixlore.dev>
In-Reply-To: <35719@nixpkgs.nixlore.dev>
References: <35719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35719#issuecomment-368734683
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35719&attempt_id=9ddbef8b-5d3c-4d14-89b3-83496e126d89)

Partial log (click to expand)
```
chmod 644 /nix/store/8kaahvlxvm08ami7jh04j4kfrnwpqhbc-ii-1.8/share/man/man1/ii.1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/8kaahvlxvm08ami7jh04j4kfrnwpqhbc-ii-1.8
shrinking /nix/store/8kaahvlxvm08ami7jh04j4kfrnwpqhbc-ii-1.8/bin/ii
gzipping man pages under /nix/store/8kaahvlxvm08ami7jh04j4kfrnwpqhbc-ii-1.8/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/8kaahvlxvm08ami7jh04j4kfrnwpqhbc-ii-1.8/bin
patching script interpreter paths in /nix/store/8kaahvlxvm08ami7jh04j4kfrnwpqhbc-ii-1.8
checking for references to /build in /nix/store/8kaahvlxvm08ami7jh04j4kfrnwpqhbc-ii-1.8...
/nix/store/8kaahvlxvm08ami7jh04j4kfrnwpqhbc-ii-1.8
```
