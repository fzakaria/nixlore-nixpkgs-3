From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jbuilder: 1.0+beta20 -> 1.0.0
Date: Wed, 11 Jul 2018 16:55:46 +0000
Message-ID: <43310.c404239634@nixpkgs.nixlore.dev>
In-Reply-To: <43310@nixpkgs.nixlore.dev>
References: <43310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43310#issuecomment-404239634
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43310&attempt_id=2b733436-5d7c-440c-bf9a-36de6150b577)

Attempted: jbuilder

Partial log (click to expand)
```
shrinking /nix/store/2car3whpncgfpzzdx016b3p88kdsk8mn-jbuilder-1.0.0/lib/ocaml/4.06.1/site-lib/dune/usexp/usexp.cmxs
shrinking /nix/store/2car3whpncgfpzzdx016b3p88kdsk8mn-jbuilder-1.0.0/lib/ocaml/4.06.1/site-lib/dune/which-program/which_program.cmxs
shrinking /nix/store/2car3whpncgfpzzdx016b3p88kdsk8mn-jbuilder-1.0.0/lib/ocaml/4.06.1/site-lib/dune/which-program/dune/which_program_dune.cmxs
shrinking /nix/store/2car3whpncgfpzzdx016b3p88kdsk8mn-jbuilder-1.0.0/lib/ocaml/4.06.1/site-lib/dune/which-program/jbuilder/which_program_jbuilder.cmxs
gzipping man pages under /nix/store/2car3whpncgfpzzdx016b3p88kdsk8mn-jbuilder-1.0.0/share/man/
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2car3whpncgfpzzdx016b3p88kdsk8mn-jbuilder-1.0.0/lib  /nix/store/2car3whpncgfpzzdx016b3p88kdsk8mn-jbuilder-1.0.0/bin
patching script interpreter paths in /nix/store/2car3whpncgfpzzdx016b3p88kdsk8mn-jbuilder-1.0.0
checking for references to /build in /nix/store/2car3whpncgfpzzdx016b3p88kdsk8mn-jbuilder-1.0.0...
/nix/store/2car3whpncgfpzzdx016b3p88kdsk8mn-jbuilder-1.0.0
```
