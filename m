From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bear: 2.3.12 -> 2.3.13
Date: Fri, 07 Sep 2018 09:51:37 +0000
Message-ID: <46308.c419387093@nixpkgs.nixlore.dev>
In-Reply-To: <46308@nixpkgs.nixlore.dev>
References: <46308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46308#issuecomment-419387093
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46308&attempt_id=a205b74e-0092-4fd5-80f8-c66deedc0769)

Attempted: bear

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/i1jvcdy17d7z0p2yg71l5k5rkcknlzs8-bear-2.3.13
shrinking /nix/store/i1jvcdy17d7z0p2yg71l5k5rkcknlzs8-bear-2.3.13/lib/bear/libear.so
gzipping man pages under /nix/store/i1jvcdy17d7z0p2yg71l5k5rkcknlzs8-bear-2.3.13/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/i1jvcdy17d7z0p2yg71l5k5rkcknlzs8-bear-2.3.13/lib  /nix/store/i1jvcdy17d7z0p2yg71l5k5rkcknlzs8-bear-2.3.13/bin
patching script interpreter paths in /nix/store/i1jvcdy17d7z0p2yg71l5k5rkcknlzs8-bear-2.3.13
/nix/store/i1jvcdy17d7z0p2yg71l5k5rkcknlzs8-bear-2.3.13/bin/bear: interpreter directive changed from "/usr/bin/env python" to "/nix/store/6b6lzbq74g95j8qlbrdjzkn2ghh81mgy-python-2.7.15/bin/python"
checking for references to /build in /nix/store/i1jvcdy17d7z0p2yg71l5k5rkcknlzs8-bear-2.3.13...
/nix/store/i1jvcdy17d7z0p2yg71l5k5rkcknlzs8-bear-2.3.13
```
