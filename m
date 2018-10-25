From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mosquitto: 1.4.15 -> 1.5.3
Date: Thu, 25 Oct 2018 04:24:36 +0000
Message-ID: <49088.c432910111@nixpkgs.nixlore.dev>
In-Reply-To: <49088@nixpkgs.nixlore.dev>
References: <49088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49088#issuecomment-432910111
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49088&attempt_id=1bf840ca-1051-47b9-8025-30ec189c2afd)

Attempted: mosquitto

Partial log (click to expand)
```
shrinking /nix/store/4nrw1daix9114psjv34rx20hldnnclmj-mosquitto-1.5.3/lib/libmosquittopp.so.1.5.3
shrinking /nix/store/4nrw1daix9114psjv34rx20hldnnclmj-mosquitto-1.5.3/lib/libmosquitto.so.1.5.3
shrinking /nix/store/4nrw1daix9114psjv34rx20hldnnclmj-mosquitto-1.5.3/sbin/mosquitto
gzipping man pages under /nix/store/4nrw1daix9114psjv34rx20hldnnclmj-mosquitto-1.5.3/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4nrw1daix9114psjv34rx20hldnnclmj-mosquitto-1.5.3/lib  /nix/store/4nrw1daix9114psjv34rx20hldnnclmj-mosquitto-1.5.3/bin  /nix/store/4nrw1daix9114psjv34rx20hldnnclmj-mosquitto-1.5.3/sbin
patching script interpreter paths in /nix/store/4nrw1daix9114psjv34rx20hldnnclmj-mosquitto-1.5.3
checking for references to /build in /nix/store/4nrw1daix9114psjv34rx20hldnnclmj-mosquitto-1.5.3...
moving /nix/store/4nrw1daix9114psjv34rx20hldnnclmj-mosquitto-1.5.3/sbin/* to /nix/store/4nrw1daix9114psjv34rx20hldnnclmj-mosquitto-1.5.3/bin
/nix/store/4nrw1daix9114psjv34rx20hldnnclmj-mosquitto-1.5.3
```
