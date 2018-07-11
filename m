From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jbuilder: 1.0+beta20 -> 1.0.0
Date: Wed, 11 Jul 2018 16:49:23 +0000
Message-ID: <43310.c404237682@nixpkgs.nixlore.dev>
In-Reply-To: <43310@nixpkgs.nixlore.dev>
References: <43310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43310#issuecomment-404237682
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43310&attempt_id=cb6e9e4f-9977-4ea7-8da6-8a7484e7495a)

Attempted: jbuilder

Partial log (click to expand)
```
shrinking /nix/store/y92wh6x3dqmhyg7mgggh6w02vssnx0yz-jbuilder-1.0.0/lib/ocaml/4.05.0/site-lib/dune/ocaml_config/ocaml_config.cmxs
shrinking /nix/store/y92wh6x3dqmhyg7mgggh6w02vssnx0yz-jbuilder-1.0.0/lib/ocaml/4.05.0/site-lib/dune/usexp/usexp.cmxs
shrinking /nix/store/y92wh6x3dqmhyg7mgggh6w02vssnx0yz-jbuilder-1.0.0/bin/dune
shrinking /nix/store/y92wh6x3dqmhyg7mgggh6w02vssnx0yz-jbuilder-1.0.0/bin/jbuilder
gzipping man pages under /nix/store/y92wh6x3dqmhyg7mgggh6w02vssnx0yz-jbuilder-1.0.0/share/man/
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/y92wh6x3dqmhyg7mgggh6w02vssnx0yz-jbuilder-1.0.0/lib  /nix/store/y92wh6x3dqmhyg7mgggh6w02vssnx0yz-jbuilder-1.0.0/bin
patching script interpreter paths in /nix/store/y92wh6x3dqmhyg7mgggh6w02vssnx0yz-jbuilder-1.0.0
checking for references to /build in /nix/store/y92wh6x3dqmhyg7mgggh6w02vssnx0yz-jbuilder-1.0.0...
/nix/store/y92wh6x3dqmhyg7mgggh6w02vssnx0yz-jbuilder-1.0.0
```
