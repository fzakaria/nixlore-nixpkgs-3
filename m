From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rsyslog: 8.38.0 -> 8.39.0
Date: Thu, 08 Nov 2018 22:48:27 +0000
Message-ID: <49951.c437184506@nixpkgs.nixlore.dev>
In-Reply-To: <49951@nixpkgs.nixlore.dev>
References: <49951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49951#issuecomment-437184506
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49951&attempt_id=61f102c0-4c78-4a53-a2d4-7d8ed1225467)

Attempted: rsyslog

Partial log (click to expand)
```
shrinking /nix/store/752b738k97bcxfhxfbvsvk5nr2anpy98-rsyslog-8.39.0/lib/rsyslog/lmnetstrms.so
shrinking /nix/store/752b738k97bcxfhxfbvsvk5nr2anpy98-rsyslog-8.39.0/lib/rsyslog/lmnet.so
shrinking /nix/store/752b738k97bcxfhxfbvsvk5nr2anpy98-rsyslog-8.39.0/lib/rsyslog/lmzlibw.so
shrinking /nix/store/752b738k97bcxfhxfbvsvk5nr2anpy98-rsyslog-8.39.0/lib/rsyslog/lmregexp.so
gzipping man pages under /nix/store/752b738k97bcxfhxfbvsvk5nr2anpy98-rsyslog-8.39.0/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/752b738k97bcxfhxfbvsvk5nr2anpy98-rsyslog-8.39.0/lib  /nix/store/752b738k97bcxfhxfbvsvk5nr2anpy98-rsyslog-8.39.0/bin  /nix/store/752b738k97bcxfhxfbvsvk5nr2anpy98-rsyslog-8.39.0/sbin
patching script interpreter paths in /nix/store/752b738k97bcxfhxfbvsvk5nr2anpy98-rsyslog-8.39.0
checking for references to /build in /nix/store/752b738k97bcxfhxfbvsvk5nr2anpy98-rsyslog-8.39.0...
moving /nix/store/752b738k97bcxfhxfbvsvk5nr2anpy98-rsyslog-8.39.0/sbin/* to /nix/store/752b738k97bcxfhxfbvsvk5nr2anpy98-rsyslog-8.39.0/bin
```
