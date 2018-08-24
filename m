From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ocamlPackages.menhir: 20170712 -> 20180530
Date: Fri, 24 Aug 2018 11:30:51 +0000
Message-ID: <45566.c415732343@nixpkgs.nixlore.dev>
In-Reply-To: <45566@nixpkgs.nixlore.dev>
References: <45566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45566#issuecomment-415732343
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45566&attempt_id=778be498-bf60-4b41-910c-2a1912ed2610)

Attempted: reason

Partial log (click to expand)
```
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/qgghdvr6c08w5kvnz5lvsz87zrx1l9s9-menhir-20180530/lib  /nix/store/qgghdvr6c08w5kvnz5lvsz87zrx1l9s9-menhir-20180530/bin
patching script interpreter paths in /nix/store/qgghdvr6c08w5kvnz5lvsz87zrx1l9s9-menhir-20180530
/nix/store/qgghdvr6c08w5kvnz5lvsz87zrx1l9s9-menhir-20180530/share/doc/menhir/demos/find-menhir.sh: interpreter directive changed from "/bin/bash" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/bash"
/nix/store/qgghdvr6c08w5kvnz5lvsz87zrx1l9s9-menhir-20180530/share/doc/menhir/demos/obsolete/ocamldep.wrapper: interpreter directive changed from "/usr/bin/env ocaml" to "/nix/store/qvkhx7xlgvzfz8lgawaaaybyj0ngyhv5-ocaml-4.06.1/bin/ocaml"
checking for references to /build in /nix/store/qgghdvr6c08w5kvnz5lvsz87zrx1l9s9-menhir-20180530...
wrong ELF type
wrong ELF type
cannot build derivation '/nix/store/6xayia4m26mkf64fm10nw900plvq1vwb-ocaml-reason-3.3.3.drv': 1 dependencies couldn't be built
error: build of '/nix/store/6xayia4m26mkf64fm10nw900plvq1vwb-ocaml-reason-3.3.3.drv' failed
```
