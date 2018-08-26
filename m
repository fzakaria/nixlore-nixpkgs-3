From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] drawpile: init at 2.0.10
Date: Sun, 26 Aug 2018 19:22:25 +0000
Message-ID: <41920.c416062805@nixpkgs.nixlore.dev>
In-Reply-To: <41920@nixpkgs.nixlore.dev>
References: <41920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41920#issuecomment-416062805
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41920&attempt_id=3f8472e7-8f6d-412a-9efa-f4673e95eb00)

Attempted: drawpile

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/g8i8m3bhxi9zvd28a9gi2lx5l369kq86-drawpile-2.0.11
shrinking /nix/store/g8i8m3bhxi9zvd28a9gi2lx5l369kq86-drawpile-2.0.11/bin/drawpile-2.0.11
shrinking /nix/store/g8i8m3bhxi9zvd28a9gi2lx5l369kq86-drawpile-2.0.11/bin/drawpile-srv
gzipping man pages under /nix/store/g8i8m3bhxi9zvd28a9gi2lx5l369kq86-drawpile-2.0.11/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/g8i8m3bhxi9zvd28a9gi2lx5l369kq86-drawpile-2.0.11/bin
patching script interpreter paths in /nix/store/g8i8m3bhxi9zvd28a9gi2lx5l369kq86-drawpile-2.0.11
checking for references to /build in /nix/store/g8i8m3bhxi9zvd28a9gi2lx5l369kq86-drawpile-2.0.11...
postPatchMkspecs
```
