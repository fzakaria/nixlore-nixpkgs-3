From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] navit: svn-5576 -> 0.5.1
Date: Wed, 22 Aug 2018 18:08:45 +0000
Message-ID: <45465.c415126304@nixpkgs.nixlore.dev>
In-Reply-To: <45465@nixpkgs.nixlore.dev>
References: <45465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45465#issuecomment-415126304
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45465&attempt_id=d57f0f68-de8c-4a4a-8131-6da0bb90f95b)

Attempted: navit

Partial log (click to expand)
```
shrinking /nix/store/r9fsnabsp731am8r171w3mglaa7q2asj-navit-0.5.1/lib64/navit/font/libfont_freetype.so
shrinking /nix/store/r9fsnabsp731am8r171w3mglaa7q2asj-navit-0.5.1/bin/maptool
shrinking /nix/store/r9fsnabsp731am8r171w3mglaa7q2asj-navit-0.5.1/bin/navit
gzipping man pages under /nix/store/r9fsnabsp731am8r171w3mglaa7q2asj-navit-0.5.1/share/man/
/nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip is /nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip
stripping (with command /nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip and flags -S) in /nix/store/r9fsnabsp731am8r171w3mglaa7q2asj-navit-0.5.1/lib64  /nix/store/r9fsnabsp731am8r171w3mglaa7q2asj-navit-0.5.1/bin
patching script interpreter paths in /nix/store/r9fsnabsp731am8r171w3mglaa7q2asj-navit-0.5.1
checking for references to /build in /nix/store/r9fsnabsp731am8r171w3mglaa7q2asj-navit-0.5.1...
moving /nix/store/r9fsnabsp731am8r171w3mglaa7q2asj-navit-0.5.1/lib64/* to /nix/store/r9fsnabsp731am8r171w3mglaa7q2asj-navit-0.5.1/lib
postPatchMkspecs
```
