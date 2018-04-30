From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poppler: 0.63.0 -> 0.64.0
Date: Mon, 30 Apr 2018 19:04:09 +0000
Message-ID: <39742.c385497073@nixpkgs.nixlore.dev>
In-Reply-To: <39742@nixpkgs.nixlore.dev>
References: <39742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39742#issuecomment-385497073
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39742&attempt_id=de615bad-1f95-4b7e-8a4b-71f47c872fe0)

Attempted: poppler_utils

Partial log (click to expand)
```
Patching '/nix/store/my95sv5kiig13h20l0q4hp65hsz0k2n3-poppler-utils-0.64.0-dev/lib/pkgconfig/poppler-glib.pc' includedir to output /nix/store/my95sv5kiig13h20l0q4hp65hsz0k2n3-poppler-utils-0.64.0-dev
Patching '/nix/store/my95sv5kiig13h20l0q4hp65hsz0k2n3-poppler-utils-0.64.0-dev/lib/pkgconfig/poppler-splash.pc' includedir to output /nix/store/my95sv5kiig13h20l0q4hp65hsz0k2n3-poppler-utils-0.64.0-dev
Patching '/nix/store/my95sv5kiig13h20l0q4hp65hsz0k2n3-poppler-utils-0.64.0-dev/lib/pkgconfig/poppler.pc' includedir to output /nix/store/my95sv5kiig13h20l0q4hp65hsz0k2n3-poppler-utils-0.64.0-dev
gzipping man pages under /nix/store/w7cd43yrk88v7g4abgv9jnadjax6ly3n-poppler-utils-0.64.0/share/man/
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/w7cd43yrk88v7g4abgv9jnadjax6ly3n-poppler-utils-0.64.0/lib  /nix/store/w7cd43yrk88v7g4abgv9jnadjax6ly3n-poppler-utils-0.64.0/bin
patching script interpreter paths in /nix/store/w7cd43yrk88v7g4abgv9jnadjax6ly3n-poppler-utils-0.64.0
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/my95sv5kiig13h20l0q4hp65hsz0k2n3-poppler-utils-0.64.0-dev/lib
patching script interpreter paths in /nix/store/my95sv5kiig13h20l0q4hp65hsz0k2n3-poppler-utils-0.64.0-dev
```
