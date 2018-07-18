From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chibi: 0.7.3 -> 0.8
Date: Wed, 18 Jul 2018 23:13:25 +0000
Message-ID: <43779.c406102574@nixpkgs.nixlore.dev>
In-Reply-To: <43779@nixpkgs.nixlore.dev>
References: <43779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43779#issuecomment-406102574
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43779&attempt_id=b51a0322-01e4-4b66-8d95-ee7bda2ef4bf)

Attempted: chibi

Partial log (click to expand)
```
Generating images
cd / && LD_LIBRARY_PATH="/nix/store/4wfbrnd28ccczsw2ygq8csgpw67bj6nc-chibi-scheme-0.8/lib:" DYLD_LIBRARY_PATH="/nix/store/4wfbrnd28ccczsw2ygq8csgpw67bj6nc-chibi-scheme-0.8/lib:" /nix/store/4wfbrnd28ccczsw2ygq8csgpw67bj6nc-chibi-scheme-0.8/bin/chibi-scheme -d /nix/store/4wfbrnd28ccczsw2ygq8csgpw67bj6nc-chibi-scheme-0.8/share/chibi/chibi.img
cd / && LD_LIBRARY_PATH="/nix/store/4wfbrnd28ccczsw2ygq8csgpw67bj6nc-chibi-scheme-0.8/lib:" DYLD_LIBRARY_PATH="/nix/store/4wfbrnd28ccczsw2ygq8csgpw67bj6nc-chibi-scheme-0.8/lib:" /nix/store/4wfbrnd28ccczsw2ygq8csgpw67bj6nc-chibi-scheme-0.8/bin/chibi-scheme -xscheme.red -d /nix/store/4wfbrnd28ccczsw2ygq8csgpw67bj6nc-chibi-scheme-0.8/share/chibi/red.img
ERROR: couldn't find file in module path: "init-7.scm"
make: [Makefile:401: install] Error 70 (ignored)
cd / && LD_LIBRARY_PATH="/nix/store/4wfbrnd28ccczsw2ygq8csgpw67bj6nc-chibi-scheme-0.8/lib:" DYLD_LIBRARY_PATH="/nix/store/4wfbrnd28ccczsw2ygq8csgpw67bj6nc-chibi-scheme-0.8/lib:" /nix/store/4wfbrnd28ccczsw2ygq8csgpw67bj6nc-chibi-scheme-0.8/bin/chibi-scheme -mchibi.snow.commands -mchibi.snow.interface -mchibi.snow.package -mchibi.snow.utils -d /nix/store/4wfbrnd28ccczsw2ygq8csgpw67bj6nc-chibi-scheme-0.8/share/chibi/snow.img
ERROR: couldn't find file in module path: "init-7.scm"
make: [Makefile:402: install] Error 70 (ignored)
post-installation fixup
/nix/store/4wfbrnd28ccczsw2ygq8csgpw67bj6nc-chibi-scheme-0.8
```
