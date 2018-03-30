From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tiled: 1.1.3 -> 1.1.4
Date: Fri, 30 Mar 2018 19:12:58 +0000
Message-ID: <38145.c377599948@nixpkgs.nixlore.dev>
In-Reply-To: <38145@nixpkgs.nixlore.dev>
References: <38145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38145#issuecomment-377599948
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38145&attempt_id=091ebb88-3ebb-4f6d-b752-c9680ba677a3)

Attempted: tiled

Partial log (click to expand)
```
shrinking /nix/store/zq69nbafa5zpw6l8i0a2vq4z1yzbhl6b-tiled-1.1.4/lib/tiled/plugins/libcsv.so
shrinking /nix/store/zq69nbafa5zpw6l8i0a2vq4z1yzbhl6b-tiled-1.1.4/lib/tiled/plugins/libflare.so
shrinking /nix/store/zq69nbafa5zpw6l8i0a2vq4z1yzbhl6b-tiled-1.1.4/lib/tiled/plugins/libpython.so
gzipping man pages under /nix/store/zq69nbafa5zpw6l8i0a2vq4z1yzbhl6b-tiled-1.1.4/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/zq69nbafa5zpw6l8i0a2vq4z1yzbhl6b-tiled-1.1.4/lib  /nix/store/zq69nbafa5zpw6l8i0a2vq4z1yzbhl6b-tiled-1.1.4/bin
patching script interpreter paths in /nix/store/zq69nbafa5zpw6l8i0a2vq4z1yzbhl6b-tiled-1.1.4
checking for references to /tmp/nix-build-tiled-1.1.4.drv-0 in /nix/store/zq69nbafa5zpw6l8i0a2vq4z1yzbhl6b-tiled-1.1.4...
postPatchMkspecs
postPatchMkspecs
```
