From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chibi: 0.7.3 -> 0.8
Date: Wed, 18 Jul 2018 23:11:59 +0000
Message-ID: <43779.c406102338@nixpkgs.nixlore.dev>
In-Reply-To: <43779@nixpkgs.nixlore.dev>
References: <43779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43779#issuecomment-406102338
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43779&attempt_id=1bf9b909-dbd1-4960-80ba-021853926bc8)

Attempted: chibi

Partial log (click to expand)
```
Generating images
cd / && LD_LIBRARY_PATH="/nix/store/awnmlw26gzwzsl9g93mz7xbdsyd35szb-chibi-scheme-0.8/lib:" DYLD_LIBRARY_PATH="/nix/store/awnmlw26gzwzsl9g93mz7xbdsyd35szb-chibi-scheme-0.8/lib:" /nix/store/awnmlw26gzwzsl9g93mz7xbdsyd35szb-chibi-scheme-0.8/bin/chibi-scheme -d /nix/store/awnmlw26gzwzsl9g93mz7xbdsyd35szb-chibi-scheme-0.8/share/chibi/chibi.img
cd / && LD_LIBRARY_PATH="/nix/store/awnmlw26gzwzsl9g93mz7xbdsyd35szb-chibi-scheme-0.8/lib:" DYLD_LIBRARY_PATH="/nix/store/awnmlw26gzwzsl9g93mz7xbdsyd35szb-chibi-scheme-0.8/lib:" /nix/store/awnmlw26gzwzsl9g93mz7xbdsyd35szb-chibi-scheme-0.8/bin/chibi-scheme -xscheme.red -d /nix/store/awnmlw26gzwzsl9g93mz7xbdsyd35szb-chibi-scheme-0.8/share/chibi/red.img
ERROR: couldn't find file in module path: "init-7.scm"
make: [Makefile:401: install] Error 70 (ignored)
cd / && LD_LIBRARY_PATH="/nix/store/awnmlw26gzwzsl9g93mz7xbdsyd35szb-chibi-scheme-0.8/lib:" DYLD_LIBRARY_PATH="/nix/store/awnmlw26gzwzsl9g93mz7xbdsyd35szb-chibi-scheme-0.8/lib:" /nix/store/awnmlw26gzwzsl9g93mz7xbdsyd35szb-chibi-scheme-0.8/bin/chibi-scheme -mchibi.snow.commands -mchibi.snow.interface -mchibi.snow.package -mchibi.snow.utils -d /nix/store/awnmlw26gzwzsl9g93mz7xbdsyd35szb-chibi-scheme-0.8/share/chibi/snow.img
ERROR: couldn't find file in module path: "init-7.scm"
make: [Makefile:402: install] Error 70 (ignored)
post-installation fixup
/nix/store/awnmlw26gzwzsl9g93mz7xbdsyd35szb-chibi-scheme-0.8
```
