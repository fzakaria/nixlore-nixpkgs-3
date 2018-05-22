From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] Freeciv: enable on darwin
Date: Tue, 22 May 2018 01:12:40 +0000
Message-ID: <40904.c390831638@nixpkgs.nixlore.dev>
In-Reply-To: <40904@nixpkgs.nixlore.dev>
References: <40904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40904#issuecomment-390831638
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40904&attempt_id=9198a329-4102-4236-aa80-0a3e7a59dc46)

Attempted: freeciv, gtk2

Partial log (click to expand)
```
shrinking /nix/store/s932v9j19gf8wjbk63l2zy0rwcznfmi4-freeciv-2.5.11/bin/freeciv-server
shrinking /nix/store/s932v9j19gf8wjbk63l2zy0rwcznfmi4-freeciv-2.5.11/bin/freeciv-manual
shrinking /nix/store/s932v9j19gf8wjbk63l2zy0rwcznfmi4-freeciv-2.5.11/bin/freeciv-mp-cli
shrinking /nix/store/s932v9j19gf8wjbk63l2zy0rwcznfmi4-freeciv-2.5.11/lib/libfreeciv.so.0.0.0
shrinking /nix/store/s932v9j19gf8wjbk63l2zy0rwcznfmi4-freeciv-2.5.11/lib/libfreeciv-srv.so.0.0.0
gzipping man pages under /nix/store/s932v9j19gf8wjbk63l2zy0rwcznfmi4-freeciv-2.5.11/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/s932v9j19gf8wjbk63l2zy0rwcznfmi4-freeciv-2.5.11/lib  /nix/store/s932v9j19gf8wjbk63l2zy0rwcznfmi4-freeciv-2.5.11/bin
patching script interpreter paths in /nix/store/s932v9j19gf8wjbk63l2zy0rwcznfmi4-freeciv-2.5.11
checking for references to /build in /nix/store/s932v9j19gf8wjbk63l2zy0rwcznfmi4-freeciv-2.5.11...
```
