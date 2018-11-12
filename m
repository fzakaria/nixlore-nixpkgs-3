From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scribusUnstable: init at 2018-10-13
Date: Mon, 12 Nov 2018 04:13:35 +0000
Message-ID: <47987.c437748277@nixpkgs.nixlore.dev>
In-Reply-To: <47987@nixpkgs.nixlore.dev>
References: <47987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47987#issuecomment-437748277
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47987&attempt_id=d39a2289-1f41-4c2b-8690-64e1e043d2eb)

Attempted: scribusUnstable

Partial log (click to expand)
```
shrinking /nix/store/qjwhw5b9n4dhcdlhs0za197rl12lpvn6-scribus-unstable-2018-10-13/lib/scribus/plugins/libxpsexplugin.so
shrinking /nix/store/qjwhw5b9n4dhcdlhs0za197rl12lpvn6-scribus-unstable-2018-10-13/lib/scribus/plugins/libsvgexplugin.so
shrinking /nix/store/qjwhw5b9n4dhcdlhs0za197rl12lpvn6-scribus-unstable-2018-10-13/lib/scribus/plugins/libscribusexportpixmap.so
shrinking /nix/store/qjwhw5b9n4dhcdlhs0za197rl12lpvn6-scribus-unstable-2018-10-13/bin/scribus
gzipping man pages under /nix/store/qjwhw5b9n4dhcdlhs0za197rl12lpvn6-scribus-unstable-2018-10-13/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/qjwhw5b9n4dhcdlhs0za197rl12lpvn6-scribus-unstable-2018-10-13/lib  /nix/store/qjwhw5b9n4dhcdlhs0za197rl12lpvn6-scribus-unstable-2018-10-13/bin
patching script interpreter paths in /nix/store/qjwhw5b9n4dhcdlhs0za197rl12lpvn6-scribus-unstable-2018-10-13
checking for references to /build in /nix/store/qjwhw5b9n4dhcdlhs0za197rl12lpvn6-scribus-unstable-2018-10-13...
postPatchMkspecs
```
