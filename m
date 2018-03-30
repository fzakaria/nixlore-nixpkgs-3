From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tiled: 1.1.3 -> 1.1.4
Date: Fri, 30 Mar 2018 19:18:42 +0000
Message-ID: <38145.c377601138@nixpkgs.nixlore.dev>
In-Reply-To: <38145@nixpkgs.nixlore.dev>
References: <38145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38145#issuecomment-377601138
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38145&attempt_id=7b82c5be-d5a1-446e-a1b2-6fc2da0ec494)

Attempted: tiled

Partial log (click to expand)
```
shrinking /nix/store/fd0siq7r9ivmazwg65g5plj9ipv5pv15-tiled-1.1.4/lib/tiled/plugins/libcsv.so
shrinking /nix/store/fd0siq7r9ivmazwg65g5plj9ipv5pv15-tiled-1.1.4/lib/libtiled.so.1.0.0
gzipping man pages under /nix/store/fd0siq7r9ivmazwg65g5plj9ipv5pv15-tiled-1.1.4/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/fd0siq7r9ivmazwg65g5plj9ipv5pv15-tiled-1.1.4/lib  /nix/store/fd0siq7r9ivmazwg65g5plj9ipv5pv15-tiled-1.1.4/bin
patching script interpreter paths in /nix/store/fd0siq7r9ivmazwg65g5plj9ipv5pv15-tiled-1.1.4
checking for references to /build in /nix/store/fd0siq7r9ivmazwg65g5plj9ipv5pv15-tiled-1.1.4...
postPatchMkspecs
postPatchMkspecs
/nix/store/fd0siq7r9ivmazwg65g5plj9ipv5pv15-tiled-1.1.4
```
