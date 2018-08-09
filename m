From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freeciv: 2.5.11 -> 2.6.0
Date: Thu, 09 Aug 2018 00:04:51 +0000
Message-ID: <44779.c411593314@nixpkgs.nixlore.dev>
In-Reply-To: <44779@nixpkgs.nixlore.dev>
References: <44779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44779#issuecomment-411593314
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44779&attempt_id=540b2a82-09c4-4dc5-ae97-06dd0ebd427c)

Attempted: freeciv

Partial log (click to expand)
```
shrinking /nix/store/zz3bqlvp7qqsk5iq38p9n7x42r9wiq7a-freeciv-2.6.0/bin/freeciv-sdl
shrinking /nix/store/zz3bqlvp7qqsk5iq38p9n7x42r9wiq7a-freeciv-2.6.0/bin/freeciv-server
shrinking /nix/store/zz3bqlvp7qqsk5iq38p9n7x42r9wiq7a-freeciv-2.6.0/lib/libfreeciv-srv.so.0.0.0
shrinking /nix/store/zz3bqlvp7qqsk5iq38p9n7x42r9wiq7a-freeciv-2.6.0/lib/libfreeciv.so.0.0.0
gzipping man pages under /nix/store/zz3bqlvp7qqsk5iq38p9n7x42r9wiq7a-freeciv-2.6.0/share/man/
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/zz3bqlvp7qqsk5iq38p9n7x42r9wiq7a-freeciv-2.6.0/lib  /nix/store/zz3bqlvp7qqsk5iq38p9n7x42r9wiq7a-freeciv-2.6.0/bin
patching script interpreter paths in /nix/store/zz3bqlvp7qqsk5iq38p9n7x42r9wiq7a-freeciv-2.6.0
checking for references to /build in /nix/store/zz3bqlvp7qqsk5iq38p9n7x42r9wiq7a-freeciv-2.6.0...
/nix/store/zz3bqlvp7qqsk5iq38p9n7x42r9wiq7a-freeciv-2.6.0
```
