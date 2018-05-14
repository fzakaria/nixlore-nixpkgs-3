From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.mate-panel: 1.20.1 -> 1.21.0
Date: Mon, 14 May 2018 08:11:54 +0000
Message-ID: <40478.c388732921@nixpkgs.nixlore.dev>
In-Reply-To: <40478@nixpkgs.nixlore.dev>
References: <40478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40478#issuecomment-388732921
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40478&attempt_id=4a10e764-96c3-45f0-b561-96caa30fb9e1)

Attempted: mate.mate-panel

Partial log (click to expand)
```
shrinking /nix/store/2hb3j91z25jra21whapq7cpwsr7m4fj1-mate-panel-1.21.0/libexec/.wnck-applet-wrapped
shrinking /nix/store/2hb3j91z25jra21whapq7cpwsr7m4fj1-mate-panel-1.21.0/bin/.mate-panel-wrapped
shrinking /nix/store/2hb3j91z25jra21whapq7cpwsr7m4fj1-mate-panel-1.21.0/bin/.mate-panel-test-applets-wrapped
shrinking /nix/store/2hb3j91z25jra21whapq7cpwsr7m4fj1-mate-panel-1.21.0/bin/.mate-desktop-item-edit-wrapped
shrinking /nix/store/2hb3j91z25jra21whapq7cpwsr7m4fj1-mate-panel-1.21.0/lib/libmate-panel-applet-4.so.1.0.1
gzipping man pages under /nix/store/2hb3j91z25jra21whapq7cpwsr7m4fj1-mate-panel-1.21.0/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2hb3j91z25jra21whapq7cpwsr7m4fj1-mate-panel-1.21.0/lib  /nix/store/2hb3j91z25jra21whapq7cpwsr7m4fj1-mate-panel-1.21.0/libexec  /nix/store/2hb3j91z25jra21whapq7cpwsr7m4fj1-mate-panel-1.21.0/bin
patching script interpreter paths in /nix/store/2hb3j91z25jra21whapq7cpwsr7m4fj1-mate-panel-1.21.0
checking for references to /build in /nix/store/2hb3j91z25jra21whapq7cpwsr7m4fj1-mate-panel-1.21.0...
```
