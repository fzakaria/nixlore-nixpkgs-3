From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nfdump: 1.6.15 -> 1.6.16
Date: Wed, 28 Feb 2018 02:19:06 +0000
Message-ID: <35920.c369098084@nixpkgs.nixlore.dev>
In-Reply-To: <35920@nixpkgs.nixlore.dev>
References: <35920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35920#issuecomment-369098084
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35920&attempt_id=c10de2ac-e3fa-49a5-b168-ccff82cea46b)

Partial log (click to expand)
```
shrinking /nix/store/jddz0kmz55knai4a07m9c7awarb4zsq5-nfdump-1.6.16/bin/nfexpire
shrinking /nix/store/jddz0kmz55knai4a07m9c7awarb4zsq5-nfdump-1.6.16/bin/nfanon
shrinking /nix/store/jddz0kmz55knai4a07m9c7awarb4zsq5-nfdump-1.6.16/bin/nfreplay
shrinking /nix/store/jddz0kmz55knai4a07m9c7awarb4zsq5-nfdump-1.6.16/lib/libnfdump-1.6.15.so
gzipping man pages under /nix/store/jddz0kmz55knai4a07m9c7awarb4zsq5-nfdump-1.6.16/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/jddz0kmz55knai4a07m9c7awarb4zsq5-nfdump-1.6.16/lib  /nix/store/jddz0kmz55knai4a07m9c7awarb4zsq5-nfdump-1.6.16/bin 
patching script interpreter paths in /nix/store/jddz0kmz55knai4a07m9c7awarb4zsq5-nfdump-1.6.16
checking for references to /tmp/nix-build-nfdump-1.6.16.drv-0 in /nix/store/jddz0kmz55knai4a07m9c7awarb4zsq5-nfdump-1.6.16...
/nix/store/jddz0kmz55knai4a07m9c7awarb4zsq5-nfdump-1.6.16
```
