From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] x42-plugins: 20180812 -> 20181103
Date: Wed, 28 Nov 2018 14:41:43 +0000
Message-ID: <51130.c442470177@nixpkgs.nixlore.dev>
In-Reply-To: <51130@nixpkgs.nixlore.dev>
References: <51130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51130#issuecomment-442470177
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51130&attempt_id=4bfb98fe-6bc6-4322-be0a-3a1991ebd293)

Attempted: x42-plugins

Partial log (click to expand)
```
shrinking /nix/store/s4za4kmw6m422pgn0ipzxj9y4aspfpfn-x42-plugins-20181103/lib/lv2/fat1.lv2/fat1.so
shrinking /nix/store/s4za4kmw6m422pgn0ipzxj9y4aspfpfn-x42-plugins-20181103/lib/lv2/fat1.lv2/fat1UI_gl.so
shrinking /nix/store/s4za4kmw6m422pgn0ipzxj9y4aspfpfn-x42-plugins-20181103/lib/lv2/fil4.lv2/fil4UI_gl.so
shrinking /nix/store/s4za4kmw6m422pgn0ipzxj9y4aspfpfn-x42-plugins-20181103/lib/lv2/fil4.lv2/fil4.so
gzipping man pages under /nix/store/s4za4kmw6m422pgn0ipzxj9y4aspfpfn-x42-plugins-20181103/share/man/
strip is /nix/store/n4hb93w6j076xcjw5pm09rdmc09s075b-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/s4za4kmw6m422pgn0ipzxj9y4aspfpfn-x42-plugins-20181103/lib  /nix/store/s4za4kmw6m422pgn0ipzxj9y4aspfpfn-x42-plugins-20181103/bin
patching script interpreter paths in /nix/store/s4za4kmw6m422pgn0ipzxj9y4aspfpfn-x42-plugins-20181103
checking for references to /build in /nix/store/s4za4kmw6m422pgn0ipzxj9y4aspfpfn-x42-plugins-20181103...
/nix/store/s4za4kmw6m422pgn0ipzxj9y4aspfpfn-x42-plugins-20181103
```
