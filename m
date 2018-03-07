From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tiled: 1.1.2 -> 1.1.3
Date: Wed, 07 Mar 2018 12:15:09 +0000
Message-ID: <36415.c371120214@nixpkgs.nixlore.dev>
In-Reply-To: <36415@nixpkgs.nixlore.dev>
References: <36415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36415#issuecomment-371120214
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36415&attempt_id=54732a03-2410-457d-94cd-02dfcb07b85c)

Partial log (click to expand)
```
shrinking /nix/store/vx3qsix626qzpfrb2sxrgapymrlmwq4b-tiled-1.1.3/lib/tiled/plugins/libcsv.so
shrinking /nix/store/vx3qsix626qzpfrb2sxrgapymrlmwq4b-tiled-1.1.3/lib/tiled/plugins/libflare.so
shrinking /nix/store/vx3qsix626qzpfrb2sxrgapymrlmwq4b-tiled-1.1.3/lib/tiled/plugins/libpython.so
gzipping man pages under /nix/store/vx3qsix626qzpfrb2sxrgapymrlmwq4b-tiled-1.1.3/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/vx3qsix626qzpfrb2sxrgapymrlmwq4b-tiled-1.1.3/lib  /nix/store/vx3qsix626qzpfrb2sxrgapymrlmwq4b-tiled-1.1.3/bin 
patching script interpreter paths in /nix/store/vx3qsix626qzpfrb2sxrgapymrlmwq4b-tiled-1.1.3
checking for references to /tmp/nix-build-tiled-1.1.3.drv-0 in /nix/store/vx3qsix626qzpfrb2sxrgapymrlmwq4b-tiled-1.1.3...
postPatchMkspecs
postPatchMkspecs
```
