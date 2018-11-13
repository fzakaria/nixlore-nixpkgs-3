From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libredirect: misc changes
Date: Tue, 13 Nov 2018 11:52:34 +0000
Message-ID: <50302.c438239743@nixpkgs.nixlore.dev>
In-Reply-To: <50302@nixpkgs.nixlore.dev>
References: <50302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50302#issuecomment-438239743
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50302&attempt_id=a472e6b8-c2a2-4aac-890d-5b6ace03a73f)

Attempted: libredirect

Partial log (click to expand)
```
install: creating directory '/nix/store/mm8xnmg80flbm0a77vz1c43kvja84pg8-libredirect-0/lib'
'libredirect.dylib' -> '/nix/store/mm8xnmg80flbm0a77vz1c43kvja84pg8-libredirect-0/lib/libredirect.dylib'
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/mm8xnmg80flbm0a77vz1c43kvja84pg8-libredirect-0/lib
patching script interpreter paths in /nix/store/mm8xnmg80flbm0a77vz1c43kvja84pg8-libredirect-0
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/jrwkwkl7gyk24y6kn5lqpi3fs9zhz6hj-libredirect-0-hook
running install tests
/nix/store/mm8xnmg80flbm0a77vz1c43kvja84pg8-libredirect-0
```
