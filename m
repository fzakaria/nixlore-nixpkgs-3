From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.zmq: init at 20180726
Date: Mon, 22 Oct 2018 06:41:56 +0000
Message-ID: <48585.c431752090@nixpkgs.nixlore.dev>
In-Reply-To: <48585@nixpkgs.nixlore.dev>
References: <48585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48585#issuecomment-431752090
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48585&attempt_id=0d1118df-b1a3-42fb-912a-f8f37db2632e)

Attempted: ocamlPackages.zmq-lwt

Partial log (click to expand)
```
Processing file zmq-lwt.install as zmq-lwt.
post-installation fixup
moving /nix/store/cbvl9yp58fihbzz7f7740rcphn039gyy-ocaml4.06.1-zmq-lwt-20180726/doc to /nix/store/cbvl9yp58fihbzz7f7740rcphn039gyy-ocaml4.06.1-zmq-lwt-20180726/share/doc
shrinking RPATHs of ELF executables and libraries in /nix/store/cbvl9yp58fihbzz7f7740rcphn039gyy-ocaml4.06.1-zmq-lwt-20180726
shrinking /nix/store/cbvl9yp58fihbzz7f7740rcphn039gyy-ocaml4.06.1-zmq-lwt-20180726/lib/ocaml/4.06.1/site-lib/zmq-lwt/zmq_lwt.cmxs
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/cbvl9yp58fihbzz7f7740rcphn039gyy-ocaml4.06.1-zmq-lwt-20180726/lib
patching script interpreter paths in /nix/store/cbvl9yp58fihbzz7f7740rcphn039gyy-ocaml4.06.1-zmq-lwt-20180726
checking for references to /build in /nix/store/cbvl9yp58fihbzz7f7740rcphn039gyy-ocaml4.06.1-zmq-lwt-20180726...
/nix/store/cbvl9yp58fihbzz7f7740rcphn039gyy-ocaml4.06.1-zmq-lwt-20180726
```
