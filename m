From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skrooge: 2.13.0 -> 2.16.2
Date: Sat, 17 Nov 2018 15:06:22 +0000
Message-ID: <50498.c439623751@nixpkgs.nixlore.dev>
In-Reply-To: <50498@nixpkgs.nixlore.dev>
References: <50498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50498#issuecomment-439623751
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50498&attempt_id=687c66b5-5083-4a8b-8c5f-69bf737cb26b)

Attempted: skrooge

Partial log (click to expand)
```
shrinking /nix/store/yk2gk6v1dhk0bj1yr2swrymn8lakggk2-skrooge-2.16.2/lib/qt-5.11/plugins/skg_dashboard.so
shrinking /nix/store/yk2gk6v1dhk0bj1yr2swrymn8lakggk2-skrooge-2.16.2/lib/qt-5.11/plugins/skg_bookmark.so
shrinking /nix/store/yk2gk6v1dhk0bj1yr2swrymn8lakggk2-skrooge-2.16.2/lib/qt-5.11/plugins/skg_advice.so
shrinking /nix/store/yk2gk6v1dhk0bj1yr2swrymn8lakggk2-skrooge-2.16.2/lib/qt-5.11/plugins/sqldrivers/libskgsqlcipher.so
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/yk2gk6v1dhk0bj1yr2swrymn8lakggk2-skrooge-2.16.2/lib  /nix/store/yk2gk6v1dhk0bj1yr2swrymn8lakggk2-skrooge-2.16.2/bin
patching script interpreter paths in /nix/store/yk2gk6v1dhk0bj1yr2swrymn8lakggk2-skrooge-2.16.2
checking for references to /build in /nix/store/yk2gk6v1dhk0bj1yr2swrymn8lakggk2-skrooge-2.16.2...
postPatchMkspecs
postPatchMkspecs
```
