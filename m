From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dump1090: fix html path
Date: Tue, 06 Feb 2018 21:15:31 +0000
Message-ID: <33255.c363566875@nixpkgs.nixlore.dev>
In-Reply-To: <33255@nixpkgs.nixlore.dev>
References: <33255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33255#issuecomment-363566875
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.33255&attempt_id=56fd48ba-c358-444f-8959-cd069e50df23)

Partial log (click to expand)
```
'public_html/style.css' -> '/nix/store/cz93rq697zv728i7yzy9b9gv20iarvic-dump1090-2014-10-31/share/dump1090/style.css'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/cz93rq697zv728i7yzy9b9gv20iarvic-dump1090-2014-10-31
shrinking /nix/store/cz93rq697zv728i7yzy9b9gv20iarvic-dump1090-2014-10-31/bin/view1090
shrinking /nix/store/cz93rq697zv728i7yzy9b9gv20iarvic-dump1090-2014-10-31/bin/dump1090
strip is /nix/store/xmpjypwjmp2qi1chs5kr0hacnh161ls4-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/cz93rq697zv728i7yzy9b9gv20iarvic-dump1090-2014-10-31/bin
patching script interpreter paths in /nix/store/cz93rq697zv728i7yzy9b9gv20iarvic-dump1090-2014-10-31
checking for references to /build in /nix/store/cz93rq697zv728i7yzy9b9gv20iarvic-dump1090-2014-10-31...
/nix/store/cz93rq697zv728i7yzy9b9gv20iarvic-dump1090-2014-10-31
```
