From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scribusUnstable: init at 2018-10-13
Date: Sun, 21 Oct 2018 07:24:10 +0000
Message-ID: <47987.c431645465@nixpkgs.nixlore.dev>
In-Reply-To: <47987@nixpkgs.nixlore.dev>
References: <47987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47987#issuecomment-431645465
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47987&attempt_id=f52768e5-f687-4762-bff4-773a283b8ea5)

Attempted: scribusUnstable

Partial log (click to expand)
```
shrinking /nix/store/qgr49cr9kg5rh3pr6hhhzd8cfxkqayhy-scribus-unstable-2018-10-13/lib/scribus/plugins/libxpsexplugin.so
shrinking /nix/store/qgr49cr9kg5rh3pr6hhhzd8cfxkqayhy-scribus-unstable-2018-10-13/lib/scribus/plugins/libsvgexplugin.so
shrinking /nix/store/qgr49cr9kg5rh3pr6hhhzd8cfxkqayhy-scribus-unstable-2018-10-13/lib/scribus/plugins/libscribusexportpixmap.so
shrinking /nix/store/qgr49cr9kg5rh3pr6hhhzd8cfxkqayhy-scribus-unstable-2018-10-13/bin/scribus
gzipping man pages under /nix/store/qgr49cr9kg5rh3pr6hhhzd8cfxkqayhy-scribus-unstable-2018-10-13/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/qgr49cr9kg5rh3pr6hhhzd8cfxkqayhy-scribus-unstable-2018-10-13/lib  /nix/store/qgr49cr9kg5rh3pr6hhhzd8cfxkqayhy-scribus-unstable-2018-10-13/bin
patching script interpreter paths in /nix/store/qgr49cr9kg5rh3pr6hhhzd8cfxkqayhy-scribus-unstable-2018-10-13
checking for references to /build in /nix/store/qgr49cr9kg5rh3pr6hhhzd8cfxkqayhy-scribus-unstable-2018-10-13...
postPatchMkspecs
```
