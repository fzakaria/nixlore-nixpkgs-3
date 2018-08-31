From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dico: 2.5 -> 2.6
Date: Fri, 31 Aug 2018 02:25:31 +0000
Message-ID: <45837.c417530352@nixpkgs.nixlore.dev>
In-Reply-To: <45837@nixpkgs.nixlore.dev>
References: <45837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45837#issuecomment-417530352
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45837&attempt_id=7651ee3d-f2b2-4972-962c-0476f7e55bbc)

Attempted: dico

Partial log (click to expand)
```
shrinking /nix/store/q0xnp7hh9ijb74330aq6k7blqyrnbq6h-dico-2.6/lib/dico/python.so
shrinking /nix/store/q0xnp7hh9ijb74330aq6k7blqyrnbq6h-dico-2.6/lib/dico/echo.so
shrinking /nix/store/q0xnp7hh9ijb74330aq6k7blqyrnbq6h-dico-2.6/lib/dico/nprefix.so
shrinking /nix/store/q0xnp7hh9ijb74330aq6k7blqyrnbq6h-dico-2.6/lib/dico/pcre.so
shrinking /nix/store/q0xnp7hh9ijb74330aq6k7blqyrnbq6h-dico-2.6/lib/libdico.so.1.0.0
gzipping man pages under /nix/store/q0xnp7hh9ijb74330aq6k7blqyrnbq6h-dico-2.6/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/q0xnp7hh9ijb74330aq6k7blqyrnbq6h-dico-2.6/lib  /nix/store/q0xnp7hh9ijb74330aq6k7blqyrnbq6h-dico-2.6/libexec  /nix/store/q0xnp7hh9ijb74330aq6k7blqyrnbq6h-dico-2.6/bin
patching script interpreter paths in /nix/store/q0xnp7hh9ijb74330aq6k7blqyrnbq6h-dico-2.6
checking for references to /build in /nix/store/q0xnp7hh9ijb74330aq6k7blqyrnbq6h-dico-2.6...
```
