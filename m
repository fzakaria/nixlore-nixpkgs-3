From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] why3: 0.88.3 -> 1.0.0
Date: Thu, 19 Jul 2018 16:38:24 +0000
Message-ID: <43819.c406339901@nixpkgs.nixlore.dev>
In-Reply-To: <43819@nixpkgs.nixlore.dev>
References: <43819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43819#issuecomment-406339901
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43819&attempt_id=9d079874-540d-4e4f-9781-184b58613df9)

Attempted: why3

Partial log (click to expand)
```
cannot build derivation '/nix/store/099bvwpqc64vpda2lrn2glvv14r10xhd-gdk-pixbuf-2.36.12.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/ksz2abf66crhbjhjgab6cqv1ly6yf14n-gtk+-2.24.32.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/jy60wh6i7haf9awm54w7wmld320m1fg4-gtksourceview-2.10.5.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/v77k0lc7q8bdr1b3v007bcd0z01njjj3-libglade-2.6.4.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/4anj35k450f78acbrqdpq955wkhjr5yn-libgnomecanvas-2.30.3.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/6mf4b3l4nik2v62srwmj1llchyqx5pbb-lablgtk-2.18.5.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/my1pgn7p9n35xjqsjdbaw5r91xijjr9i-coq-8.7.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/174i0ivbx97kr2yshfdazw4j97vi21cw-ocamlgraph-1.8.8.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/a83nznn953qb26cz9qpfzqkvs9jl9w0l-why3-1.0.0.drv': 3 dependencies couldn't be built
error: build of '/nix/store/a83nznn953qb26cz9qpfzqkvs9jl9w0l-why3-1.0.0.drv' failed
```
