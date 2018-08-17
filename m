From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dar: 2.5.15 -> 2.5.16
Date: Fri, 17 Aug 2018 11:43:57 +0000
Message-ID: <45245.c413840009@nixpkgs.nixlore.dev>
In-Reply-To: <45245@nixpkgs.nixlore.dev>
References: <45245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45245#issuecomment-413840009
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45245&attempt_id=980b88b1-ed4a-4eb2-abda-e88aced26b67)

Attempted: dar

Partial log (click to expand)
```
shrinking /nix/store/brwqh6j0w6pzkpwbjsqxjblj5qr438n1-dar-2.5.16/bin/dar
shrinking /nix/store/brwqh6j0w6pzkpwbjsqxjblj5qr438n1-dar-2.5.16/bin/dar_cp
shrinking /nix/store/brwqh6j0w6pzkpwbjsqxjblj5qr438n1-dar-2.5.16/bin/dar_slave
shrinking /nix/store/brwqh6j0w6pzkpwbjsqxjblj5qr438n1-dar-2.5.16/bin/dar_split
shrinking /nix/store/brwqh6j0w6pzkpwbjsqxjblj5qr438n1-dar-2.5.16/bin/dar_xform
gzipping man pages under /nix/store/brwqh6j0w6pzkpwbjsqxjblj5qr438n1-dar-2.5.16/share/man/
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/brwqh6j0w6pzkpwbjsqxjblj5qr438n1-dar-2.5.16/lib  /nix/store/brwqh6j0w6pzkpwbjsqxjblj5qr438n1-dar-2.5.16/bin
patching script interpreter paths in /nix/store/brwqh6j0w6pzkpwbjsqxjblj5qr438n1-dar-2.5.16
checking for references to /build in /nix/store/brwqh6j0w6pzkpwbjsqxjblj5qr438n1-dar-2.5.16...
```
