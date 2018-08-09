From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freeciv: 2.5.11 -> 2.6.0
Date: Thu, 09 Aug 2018 00:00:46 +0000
Message-ID: <44779.c411592533@nixpkgs.nixlore.dev>
In-Reply-To: <44779@nixpkgs.nixlore.dev>
References: <44779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44779#issuecomment-411592533
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44779&attempt_id=65e4aee7-8eee-489d-841f-d909cc2c5480)

Attempted: freeciv

Partial log (click to expand)
```
shrinking /nix/store/mqb9g6lkyavipdkfc7w366g023g060p0-freeciv-2.6.0/bin/freeciv-server
shrinking /nix/store/mqb9g6lkyavipdkfc7w366g023g060p0-freeciv-2.6.0/bin/freeciv-sdl
shrinking /nix/store/mqb9g6lkyavipdkfc7w366g023g060p0-freeciv-2.6.0/bin/freeciv-mp-cli
shrinking /nix/store/mqb9g6lkyavipdkfc7w366g023g060p0-freeciv-2.6.0/lib/libfreeciv.so.0.0.0
shrinking /nix/store/mqb9g6lkyavipdkfc7w366g023g060p0-freeciv-2.6.0/lib/libfreeciv-srv.so.0.0.0
gzipping man pages under /nix/store/mqb9g6lkyavipdkfc7w366g023g060p0-freeciv-2.6.0/share/man/
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/mqb9g6lkyavipdkfc7w366g023g060p0-freeciv-2.6.0/lib  /nix/store/mqb9g6lkyavipdkfc7w366g023g060p0-freeciv-2.6.0/bin 
patching script interpreter paths in /nix/store/mqb9g6lkyavipdkfc7w366g023g060p0-freeciv-2.6.0
checking for references to /tmp/nix-build-freeciv-2.6.0.drv-0 in /nix/store/mqb9g6lkyavipdkfc7w366g023g060p0-freeciv-2.6.0...
```
