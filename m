From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dico: 2.6 -> 2.7
Date: Wed, 03 Oct 2018 20:51:57 +0000
Message-ID: <47806.c426798086@nixpkgs.nixlore.dev>
In-Reply-To: <47806@nixpkgs.nixlore.dev>
References: <47806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47806#issuecomment-426798086
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47806&attempt_id=14cc51cf-9cd8-4cbc-87fa-194b23afd8cd)

Attempted: dico

Partial log (click to expand)
```
shrinking /nix/store/98xr47921g1yyca3ly3gfagy0ja0h221-dico-2.7/lib/dico/echo.so
shrinking /nix/store/98xr47921g1yyca3ly3gfagy0ja0h221-dico-2.7/lib/dico/word.so
shrinking /nix/store/98xr47921g1yyca3ly3gfagy0ja0h221-dico-2.7/lib/dico/stratall.so
shrinking /nix/store/98xr47921g1yyca3ly3gfagy0ja0h221-dico-2.7/lib/libdico.so.2.0.0
shrinking /nix/store/98xr47921g1yyca3ly3gfagy0ja0h221-dico-2.7/libexec/idxgcide
gzipping man pages under /nix/store/98xr47921g1yyca3ly3gfagy0ja0h221-dico-2.7/share/man/
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/98xr47921g1yyca3ly3gfagy0ja0h221-dico-2.7/lib  /nix/store/98xr47921g1yyca3ly3gfagy0ja0h221-dico-2.7/libexec  /nix/store/98xr47921g1yyca3ly3gfagy0ja0h221-dico-2.7/bin
patching script interpreter paths in /nix/store/98xr47921g1yyca3ly3gfagy0ja0h221-dico-2.7
checking for references to /build in /nix/store/98xr47921g1yyca3ly3gfagy0ja0h221-dico-2.7...
```
