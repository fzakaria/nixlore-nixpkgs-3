From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.zmq: fix build with non-default OCaml
Date: Thu, 08 Nov 2018 19:34:04 +0000
Message-ID: <49921.c437127428@nixpkgs.nixlore.dev>
In-Reply-To: <49921@nixpkgs.nixlore.dev>
References: <49921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49921#issuecomment-437127428
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49921&attempt_id=1797d14a-5f2d-4c4c-b143-296ce669374f)

Attempted: ocamlPackages_latest.zmq

Partial log (click to expand)
```
moving /nix/store/3d9mi4bn26nk401pnd67mwxg9ah0l7ln-ocaml4.07.1-zmq-20180726/doc to /nix/store/3d9mi4bn26nk401pnd67mwxg9ah0l7ln-ocaml4.07.1-zmq-20180726/share/doc
shrinking RPATHs of ELF executables and libraries in /nix/store/3d9mi4bn26nk401pnd67mwxg9ah0l7ln-ocaml4.07.1-zmq-20180726
shrinking /nix/store/3d9mi4bn26nk401pnd67mwxg9ah0l7ln-ocaml4.07.1-zmq-20180726/lib/ocaml/4.07.1/site-lib/stublibs/dllzmq_stubs.so
shrinking /nix/store/3d9mi4bn26nk401pnd67mwxg9ah0l7ln-ocaml4.07.1-zmq-20180726/lib/ocaml/4.07.1/site-lib/zmq/zmq.cmxs
shrinking /nix/store/3d9mi4bn26nk401pnd67mwxg9ah0l7ln-ocaml4.07.1-zmq-20180726/lib/ocaml/4.07.1/site-lib/zmq/deferred/zmq_deferred.cmxs
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3d9mi4bn26nk401pnd67mwxg9ah0l7ln-ocaml4.07.1-zmq-20180726/lib
patching script interpreter paths in /nix/store/3d9mi4bn26nk401pnd67mwxg9ah0l7ln-ocaml4.07.1-zmq-20180726
checking for references to /build in /nix/store/3d9mi4bn26nk401pnd67mwxg9ah0l7ln-ocaml4.07.1-zmq-20180726...
/nix/store/3d9mi4bn26nk401pnd67mwxg9ah0l7ln-ocaml4.07.1-zmq-20180726
```
