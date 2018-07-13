From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomacs: 3.10.0 -> 3.10.2
Date: Fri, 13 Jul 2018 08:08:50 +0000
Message-ID: <43465.c404759843@nixpkgs.nixlore.dev>
In-Reply-To: <43465@nixpkgs.nixlore.dev>
References: <43465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43465#issuecomment-404759843
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43465&attempt_id=cfe3719f-5ad5-4639-9cf8-95fb030be93b)

Attempted: nomacs

Partial log (click to expand)
```
shrinking /nix/store/2g7sl8xpmfrlfrgxvhpd2mm8jy9rw49i-nomacs-3.10.2/bin/.nomacs-wrapped
shrinking /nix/store/2g7sl8xpmfrlfrgxvhpd2mm8jy9rw49i-nomacs-3.10.2/lib/libnomacsCore.so.3.10.0
gzipping man pages under /nix/store/2g7sl8xpmfrlfrgxvhpd2mm8jy9rw49i-nomacs-3.10.2/share/man/
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2g7sl8xpmfrlfrgxvhpd2mm8jy9rw49i-nomacs-3.10.2/lib  /nix/store/2g7sl8xpmfrlfrgxvhpd2mm8jy9rw49i-nomacs-3.10.2/bin 
patching script interpreter paths in /nix/store/2g7sl8xpmfrlfrgxvhpd2mm8jy9rw49i-nomacs-3.10.2
checking for references to /tmp/nix-build-nomacs-3.10.2.drv-0 in /nix/store/2g7sl8xpmfrlfrgxvhpd2mm8jy9rw49i-nomacs-3.10.2...
postPatchMkspecs
postPatchMkspecs
/nix/store/2g7sl8xpmfrlfrgxvhpd2mm8jy9rw49i-nomacs-3.10.2
```
