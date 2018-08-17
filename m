From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jbuilder: 1.0.0 -> 1.0.1
Date: Fri, 17 Aug 2018 08:28:31 +0000
Message-ID: <45216.c413795669@nixpkgs.nixlore.dev>
In-Reply-To: <45216@nixpkgs.nixlore.dev>
References: <45216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45216#issuecomment-413795669
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45216&attempt_id=ac30347c-5c6f-47b7-8889-2f7fc105da75)

Attempted: jbuilder

Partial log (click to expand)
```
shrinking /nix/store/r88gqin8i4mrvlcdmrmdr6axyj19b7h1-jbuilder-1.0.1/lib/ocaml/4.05.0/site-lib/dune/which-program/dune/which_program_dune.cmxs
shrinking /nix/store/r88gqin8i4mrvlcdmrmdr6axyj19b7h1-jbuilder-1.0.1/lib/ocaml/4.05.0/site-lib/dune/configurator/configurator.cmxs
shrinking /nix/store/r88gqin8i4mrvlcdmrmdr6axyj19b7h1-jbuilder-1.0.1/bin/jbuilder
shrinking /nix/store/r88gqin8i4mrvlcdmrmdr6axyj19b7h1-jbuilder-1.0.1/bin/dune
gzipping man pages under /nix/store/r88gqin8i4mrvlcdmrmdr6axyj19b7h1-jbuilder-1.0.1/share/man/
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/r88gqin8i4mrvlcdmrmdr6axyj19b7h1-jbuilder-1.0.1/lib  /nix/store/r88gqin8i4mrvlcdmrmdr6axyj19b7h1-jbuilder-1.0.1/bin
patching script interpreter paths in /nix/store/r88gqin8i4mrvlcdmrmdr6axyj19b7h1-jbuilder-1.0.1
checking for references to /build in /nix/store/r88gqin8i4mrvlcdmrmdr6axyj19b7h1-jbuilder-1.0.1...
/nix/store/r88gqin8i4mrvlcdmrmdr6axyj19b7h1-jbuilder-1.0.1
```
