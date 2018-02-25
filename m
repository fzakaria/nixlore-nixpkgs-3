From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tig: 2.3.2 -> 2.3.3
Date: Sun, 25 Feb 2018 11:35:37 +0000
Message-ID: <35535.c368302162@nixpkgs.nixlore.dev>
In-Reply-To: <35535@nixpkgs.nixlore.dev>
References: <35535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35535#issuecomment-368302162
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35535&attempt_id=ec82b40d-f6f7-4cb7-94ef-e249231ca69d)

Partial log (click to expand)
```
rm doc/tigmanual.7.xml doc/tig.1.xml doc/tigrc.5.xml
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/2i0h5k97sab69xdddz7wx4a3k9gs7iw6-tig-2.3.3
shrinking /nix/store/2i0h5k97sab69xdddz7wx4a3k9gs7iw6-tig-2.3.3/bin/.tig-wrapped
gzipping man pages under /nix/store/2i0h5k97sab69xdddz7wx4a3k9gs7iw6-tig-2.3.3/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/2i0h5k97sab69xdddz7wx4a3k9gs7iw6-tig-2.3.3/bin 
patching script interpreter paths in /nix/store/2i0h5k97sab69xdddz7wx4a3k9gs7iw6-tig-2.3.3
checking for references to /tmp/nix-build-tig-2.3.3.drv-0 in /nix/store/2i0h5k97sab69xdddz7wx4a3k9gs7iw6-tig-2.3.3...
/nix/store/2i0h5k97sab69xdddz7wx4a3k9gs7iw6-tig-2.3.3
```
