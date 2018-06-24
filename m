From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.cppo: 1.5.0 -> 1.6.4
Date: Sun, 24 Jun 2018 22:45:40 +0000
Message-ID: <42342.c399794406@nixpkgs.nixlore.dev>
In-Reply-To: <42342@nixpkgs.nixlore.dev>
References: <42342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42342#issuecomment-399794406
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42342&attempt_id=782d01a0-254e-4861-b1d9-ce5415028d53)

Attempted: ocamlPackages.cppo

Partial log (click to expand)
```
post-installation fixup
moving /nix/store/kmkg69y93ss3lpmlkxx5pvxvzk4xhycl-cppo-1.6.4/doc to /nix/store/kmkg69y93ss3lpmlkxx5pvxvzk4xhycl-cppo-1.6.4/share/doc
shrinking RPATHs of ELF executables and libraries in /nix/store/kmkg69y93ss3lpmlkxx5pvxvzk4xhycl-cppo-1.6.4
shrinking /nix/store/kmkg69y93ss3lpmlkxx5pvxvzk4xhycl-cppo-1.6.4/bin/cppo
shrinking /nix/store/kmkg69y93ss3lpmlkxx5pvxvzk4xhycl-cppo-1.6.4/lib/ocaml/4.06.1/site-lib/cppo_ocamlbuild/cppo_ocamlbuild.cmxs
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/kmkg69y93ss3lpmlkxx5pvxvzk4xhycl-cppo-1.6.4/lib  /nix/store/kmkg69y93ss3lpmlkxx5pvxvzk4xhycl-cppo-1.6.4/bin
patching script interpreter paths in /nix/store/kmkg69y93ss3lpmlkxx5pvxvzk4xhycl-cppo-1.6.4
checking for references to /build in /nix/store/kmkg69y93ss3lpmlkxx5pvxvzk4xhycl-cppo-1.6.4...
/nix/store/kmkg69y93ss3lpmlkxx5pvxvzk4xhycl-cppo-1.6.4
```
