From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atd: 1.12.0 -> 2.0.0
Date: Wed, 15 Aug 2018 08:32:49 +0000
Message-ID: <45046.c413130788@nixpkgs.nixlore.dev>
In-Reply-To: <45046@nixpkgs.nixlore.dev>
References: <45046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45046#issuecomment-413130788
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45046&attempt_id=136d8a8f-d525-4ac6-90c8-342599d55486)

Attempted: ocamlPackages.atd

Partial log (click to expand)
```
shrinking /nix/store/j8rdbcfbdidyb8hvpba97w6yx207jk3d-ocaml4.06.1-atd-2.0.0/lib/ocaml/4.06.1/site-lib/atdgen-runtime/atdgen_runtime.cmxs
shrinking /nix/store/j8rdbcfbdidyb8hvpba97w6yx207jk3d-ocaml4.06.1-atd-2.0.0/lib/ocaml/4.06.1/site-lib/atd/atd.cmxs
shrinking /nix/store/j8rdbcfbdidyb8hvpba97w6yx207jk3d-ocaml4.06.1-atd-2.0.0/lib/ocaml/4.06.1/site-lib/atdgen/atdgen.cmxs
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/j8rdbcfbdidyb8hvpba97w6yx207jk3d-ocaml4.06.1-atd-2.0.0/lib  /nix/store/j8rdbcfbdidyb8hvpba97w6yx207jk3d-ocaml4.06.1-atd-2.0.0/bin
patching script interpreter paths in /nix/store/j8rdbcfbdidyb8hvpba97w6yx207jk3d-ocaml4.06.1-atd-2.0.0
/nix/store/j8rdbcfbdidyb8hvpba97w6yx207jk3d-ocaml4.06.1-atd-2.0.0/bin/cppo-json: interpreter directive changed from " /bin/sh" to "/nix/store/7q3ayirslrcva28wava6zpjcflcz1h3b-bash-4.4-p23/bin/sh"
/nix/store/j8rdbcfbdidyb8hvpba97w6yx207jk3d-ocaml4.06.1-atd-2.0.0/bin/atdgen-cppo: interpreter directive changed from " /bin/sh -e" to "/nix/store/7q3ayirslrcva28wava6zpjcflcz1h3b-bash-4.4-p23/bin/sh -e"
checking for references to /build in /nix/store/j8rdbcfbdidyb8hvpba97w6yx207jk3d-ocaml4.06.1-atd-2.0.0...
/nix/store/j8rdbcfbdidyb8hvpba97w6yx207jk3d-ocaml4.06.1-atd-2.0.0
```
