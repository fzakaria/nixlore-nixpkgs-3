From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] conky: init latest
Date: Tue, 27 Nov 2018 21:54:36 +0000
Message-ID: <51147.c442231837@nixpkgs.nixlore.dev>
In-Reply-To: <51147@nixpkgs.nixlore.dev>
References: <51147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51147#issuecomment-442231837
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51147&attempt_id=6c2291b0-d6b3-487f-bea3-950abedb7e9c)

Attempted: conky

Partial log (click to expand)
```
shrinking /nix/store/mj42g7h09qlc9qv6vhadbkv5rj4pd325-conky-1.10.8/bin/conky
shrinking /nix/store/mj42g7h09qlc9qv6vhadbkv5rj4pd325-conky-1.10.8/lib/conky/libcairo_imlib2_helper.so
shrinking /nix/store/mj42g7h09qlc9qv6vhadbkv5rj4pd325-conky-1.10.8/lib/conky/libcairo.so
shrinking /nix/store/mj42g7h09qlc9qv6vhadbkv5rj4pd325-conky-1.10.8/lib/conky/libimlib2.so
gzipping man pages under /nix/store/mj42g7h09qlc9qv6vhadbkv5rj4pd325-conky-1.10.8/share/man/
strip is /nix/store/n4hb93w6j076xcjw5pm09rdmc09s075b-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/mj42g7h09qlc9qv6vhadbkv5rj4pd325-conky-1.10.8/lib  /nix/store/mj42g7h09qlc9qv6vhadbkv5rj4pd325-conky-1.10.8/bin
patching script interpreter paths in /nix/store/mj42g7h09qlc9qv6vhadbkv5rj4pd325-conky-1.10.8
checking for references to /build in /nix/store/mj42g7h09qlc9qv6vhadbkv5rj4pd325-conky-1.10.8...
/nix/store/mj42g7h09qlc9qv6vhadbkv5rj4pd325-conky-1.10.8
```
