From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] diff-pdf: init at 2017-12-30.
Date: Tue, 06 Feb 2018 18:34:14 +0000
Message-ID: <34674.c363520357@nixpkgs.nixlore.dev>
In-Reply-To: <34674@nixpkgs.nixlore.dev>
References: <34674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34674#issuecomment-363520357
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34674&attempt_id=22839546-1e3d-4130-93ac-1dad9ece7995)

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source'
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/2yk03bwx03pskk0vyl1ilyb6wra31pn3-diff-pdf-2017-12-30
shrinking /nix/store/2yk03bwx03pskk0vyl1ilyb6wra31pn3-diff-pdf-2017-12-30/bin/diff-pdf
strip is /nix/store/xmpjypwjmp2qi1chs5kr0hacnh161ls4-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/2yk03bwx03pskk0vyl1ilyb6wra31pn3-diff-pdf-2017-12-30/bin
patching script interpreter paths in /nix/store/2yk03bwx03pskk0vyl1ilyb6wra31pn3-diff-pdf-2017-12-30
checking for references to /build in /nix/store/2yk03bwx03pskk0vyl1ilyb6wra31pn3-diff-pdf-2017-12-30...
/nix/store/2yk03bwx03pskk0vyl1ilyb6wra31pn3-diff-pdf-2017-12-30
```
