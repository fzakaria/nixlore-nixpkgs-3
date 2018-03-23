From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libdvdread: 5.0.3 -> 6.0.0
Date: Fri, 23 Mar 2018 19:49:30 +0000
Message-ID: <37662.c375779456@nixpkgs.nixlore.dev>
In-Reply-To: <37662@nixpkgs.nixlore.dev>
References: <37662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37662#issuecomment-375779456
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37662&attempt_id=6f3c8b8e-a4fa-4700-b373-d53371f61156)

Attempted: handbrake, dvdbackup, gnome_mplayer

Partial log (click to expand)
```
bPreFixupPhase
post-installation fixup
Wrapping program /nix/store/7bdl8nh8in4camkn20j99siwxzkrsq7k-gnome-mplayer-1.0.9/bin/gnome-mplayer
shrinking RPATHs of ELF executables and libraries in /nix/store/7bdl8nh8in4camkn20j99siwxzkrsq7k-gnome-mplayer-1.0.9
shrinking /nix/store/7bdl8nh8in4camkn20j99siwxzkrsq7k-gnome-mplayer-1.0.9/bin/.gnome-mplayer-wrapped
gzipping man pages under /nix/store/7bdl8nh8in4camkn20j99siwxzkrsq7k-gnome-mplayer-1.0.9/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/7bdl8nh8in4camkn20j99siwxzkrsq7k-gnome-mplayer-1.0.9/bin 
patching script interpreter paths in /nix/store/7bdl8nh8in4camkn20j99siwxzkrsq7k-gnome-mplayer-1.0.9
checking for references to /tmp/nix-build-gnome-mplayer-1.0.9.drv-0 in /nix/store/7bdl8nh8in4camkn20j99siwxzkrsq7k-gnome-mplayer-1.0.9...
```
