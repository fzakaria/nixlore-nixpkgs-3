From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] universal-ctags: 2018-01-0 -> 2018-07-23
Date: Fri, 27 Jul 2018 13:34:09 +0000
Message-ID: <44150.c408419821@nixpkgs.nixlore.dev>
In-Reply-To: <44150@nixpkgs.nixlore.dev>
References: <44150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44150#issuecomment-408419821
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44150&attempt_id=13f4b6bb-c5f4-4f03-8df3-b0cb246be8a2)

Attempted: universal-ctags

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/mpw07j1y1y4w3681an4b9n2s4mdayd93-universal-ctags-2018-07-23
shrinking /nix/store/mpw07j1y1y4w3681an4b9n2s4mdayd93-universal-ctags-2018-07-23/bin/readtags
shrinking /nix/store/mpw07j1y1y4w3681an4b9n2s4mdayd93-universal-ctags-2018-07-23/bin/ctags
gzipping man pages under /nix/store/mpw07j1y1y4w3681an4b9n2s4mdayd93-universal-ctags-2018-07-23/share/man/
strip is /nix/store/a245zacjzf3qw0davhvlfarihcy2yyrc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/mpw07j1y1y4w3681an4b9n2s4mdayd93-universal-ctags-2018-07-23/bin
patching script interpreter paths in /nix/store/mpw07j1y1y4w3681an4b9n2s4mdayd93-universal-ctags-2018-07-23
checking for references to /build in /nix/store/mpw07j1y1y4w3681an4b9n2s4mdayd93-universal-ctags-2018-07-23...
/nix/store/mpw07j1y1y4w3681an4b9n2s4mdayd93-universal-ctags-2018-07-23
```
