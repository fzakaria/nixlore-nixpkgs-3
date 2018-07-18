From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.mate-panel: 1.21.0 -> 1.21.1
Date: Wed, 18 Jul 2018 17:31:44 +0000
Message-ID: <43749.c406012364@nixpkgs.nixlore.dev>
In-Reply-To: <43749@nixpkgs.nixlore.dev>
References: <43749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43749#issuecomment-406012364
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43749&attempt_id=254ebb0f-1138-44db-a639-6ea43193333e)

Attempted: mate.mate-panel

Partial log (click to expand)
```
shrinking /nix/store/0w47iy23jnsfbmb7chvz7pmn80nx8xw4-mate-panel-1.21.1/lib/libmate-panel-applet-4.so.1.0.1
shrinking /nix/store/0w47iy23jnsfbmb7chvz7pmn80nx8xw4-mate-panel-1.21.1/bin/.mate-panel-wrapped
shrinking /nix/store/0w47iy23jnsfbmb7chvz7pmn80nx8xw4-mate-panel-1.21.1/bin/.mate-desktop-item-edit-wrapped
shrinking /nix/store/0w47iy23jnsfbmb7chvz7pmn80nx8xw4-mate-panel-1.21.1/bin/.mate-panel-test-applets-wrapped
gzipping man pages under /nix/store/0w47iy23jnsfbmb7chvz7pmn80nx8xw4-mate-panel-1.21.1/share/man/
strip is /nix/store/7iyn7gn33i7xxjgmwf25k20246y6nd9d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0w47iy23jnsfbmb7chvz7pmn80nx8xw4-mate-panel-1.21.1/lib  /nix/store/0w47iy23jnsfbmb7chvz7pmn80nx8xw4-mate-panel-1.21.1/libexec  /nix/store/0w47iy23jnsfbmb7chvz7pmn80nx8xw4-mate-panel-1.21.1/bin
patching script interpreter paths in /nix/store/0w47iy23jnsfbmb7chvz7pmn80nx8xw4-mate-panel-1.21.1
checking for references to /build in /nix/store/0w47iy23jnsfbmb7chvz7pmn80nx8xw4-mate-panel-1.21.1...
/nix/store/0w47iy23jnsfbmb7chvz7pmn80nx8xw4-mate-panel-1.21.1
```
