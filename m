From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libredirect: misc changes
Date: Tue, 13 Nov 2018 15:09:29 +0000
Message-ID: <50302.c438299913@nixpkgs.nixlore.dev>
In-Reply-To: <50302@nixpkgs.nixlore.dev>
References: <50302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50302#issuecomment-438299913
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50302&attempt_id=fc474d57-53d6-43b3-89b1-506e21a7d7c9)

Attempted: libredirect

Partial log (click to expand)
```
install: creating directory '/nix/store/y69lp7hjxc81ddsci16clg6vdhvm9szy-libredirect-0/lib'
'libredirect.dylib' -> '/nix/store/y69lp7hjxc81ddsci16clg6vdhvm9szy-libredirect-0/lib/libredirect.dylib'
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/y69lp7hjxc81ddsci16clg6vdhvm9szy-libredirect-0/lib
patching script interpreter paths in /nix/store/y69lp7hjxc81ddsci16clg6vdhvm9szy-libredirect-0
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/i1y39prhqbwv0sx9sfs88mxby24y99fj-libredirect-0-hook
running install tests
/nix/store/y69lp7hjxc81ddsci16clg6vdhvm9szy-libredirect-0
```
