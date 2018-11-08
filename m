From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.zmq: fix build with non-default OCaml
Date: Thu, 08 Nov 2018 19:33:16 +0000
Message-ID: <49921.c437127210@nixpkgs.nixlore.dev>
In-Reply-To: <49921@nixpkgs.nixlore.dev>
References: <49921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49921#issuecomment-437127210
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49921&attempt_id=eea15ff5-1919-42a1-b3cb-289d80fc71fd)

Attempted: ocamlPackages_latest.zmq

Partial log (click to expand)
```
moving /nix/store/a49xls7wvm7lkwgsvaprq8jb3i6il6y0-ocaml4.07.1-zmq-20180726/doc to /nix/store/a49xls7wvm7lkwgsvaprq8jb3i6il6y0-ocaml4.07.1-zmq-20180726/share/doc
shrinking RPATHs of ELF executables and libraries in /nix/store/a49xls7wvm7lkwgsvaprq8jb3i6il6y0-ocaml4.07.1-zmq-20180726
shrinking /nix/store/a49xls7wvm7lkwgsvaprq8jb3i6il6y0-ocaml4.07.1-zmq-20180726/lib/ocaml/4.07.1/site-lib/zmq/deferred/zmq_deferred.cmxs
shrinking /nix/store/a49xls7wvm7lkwgsvaprq8jb3i6il6y0-ocaml4.07.1-zmq-20180726/lib/ocaml/4.07.1/site-lib/zmq/zmq.cmxs
shrinking /nix/store/a49xls7wvm7lkwgsvaprq8jb3i6il6y0-ocaml4.07.1-zmq-20180726/lib/ocaml/4.07.1/site-lib/stublibs/dllzmq_stubs.so
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/a49xls7wvm7lkwgsvaprq8jb3i6il6y0-ocaml4.07.1-zmq-20180726/lib
patching script interpreter paths in /nix/store/a49xls7wvm7lkwgsvaprq8jb3i6il6y0-ocaml4.07.1-zmq-20180726
checking for references to /build in /nix/store/a49xls7wvm7lkwgsvaprq8jb3i6il6y0-ocaml4.07.1-zmq-20180726...
/nix/store/a49xls7wvm7lkwgsvaprq8jb3i6il6y0-ocaml4.07.1-zmq-20180726
```
