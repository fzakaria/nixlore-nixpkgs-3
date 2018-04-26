From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quazip: 0.7.3 -> 0.7.4
Date: Thu, 26 Apr 2018 18:30:26 +0000
Message-ID: <39501.c384744555@nixpkgs.nixlore.dev>
In-Reply-To: <39501@nixpkgs.nixlore.dev>
References: <39501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39501#issuecomment-384744555
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39501&attempt_id=b6012019-cb00-4a66-be19-524b6bd267c1)

Attempted: tomahawk, qmapshack

Partial log (click to expand)
```
shrinking /nix/store/vcxhxhyqydxz8lzjw9kjf375y4rvdr9n-qmapshack-1.11.1/bin/qmaptool
shrinking /nix/store/vcxhxhyqydxz8lzjw9kjf375y4rvdr9n-qmapshack-1.11.1/bin/qmt_rgb2pct
shrinking /nix/store/vcxhxhyqydxz8lzjw9kjf375y4rvdr9n-qmapshack-1.11.1/bin/qmt_map2jnx
gzipping man pages under /nix/store/vcxhxhyqydxz8lzjw9kjf375y4rvdr9n-qmapshack-1.11.1/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vcxhxhyqydxz8lzjw9kjf375y4rvdr9n-qmapshack-1.11.1/bin
patching script interpreter paths in /nix/store/vcxhxhyqydxz8lzjw9kjf375y4rvdr9n-qmapshack-1.11.1
checking for references to /build in /nix/store/vcxhxhyqydxz8lzjw9kjf375y4rvdr9n-qmapshack-1.11.1...
postPatchMkspecs
error: build of '/nix/store/fpkrjzjdg646spfh10c53sr2982apmv8-tomahawk-0.8.4.drv' failed
```
