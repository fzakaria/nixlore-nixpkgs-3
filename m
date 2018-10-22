From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.zmq: init at 20180726
Date: Mon, 22 Oct 2018 06:43:01 +0000
Message-ID: <48585.c431752261@nixpkgs.nixlore.dev>
In-Reply-To: <48585@nixpkgs.nixlore.dev>
References: <48585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48585#issuecomment-431752261
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48585&attempt_id=1591ba15-80e6-4fa0-84a4-0dee968f226d)

Attempted: ocamlPackages.zmq-lwt

Partial log (click to expand)
```
Processing file zmq-lwt.install as zmq-lwt.
post-installation fixup
moving /nix/store/c6xd0kixaz2qmq4ss18fv7l4hsqr9n8d-ocaml4.06.1-zmq-lwt-20180726/doc to /nix/store/c6xd0kixaz2qmq4ss18fv7l4hsqr9n8d-ocaml4.06.1-zmq-lwt-20180726/share/doc
shrinking RPATHs of ELF executables and libraries in /nix/store/c6xd0kixaz2qmq4ss18fv7l4hsqr9n8d-ocaml4.06.1-zmq-lwt-20180726
shrinking /nix/store/c6xd0kixaz2qmq4ss18fv7l4hsqr9n8d-ocaml4.06.1-zmq-lwt-20180726/lib/ocaml/4.06.1/site-lib/zmq-lwt/zmq_lwt.cmxs
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/c6xd0kixaz2qmq4ss18fv7l4hsqr9n8d-ocaml4.06.1-zmq-lwt-20180726/lib
patching script interpreter paths in /nix/store/c6xd0kixaz2qmq4ss18fv7l4hsqr9n8d-ocaml4.06.1-zmq-lwt-20180726
checking for references to /build in /nix/store/c6xd0kixaz2qmq4ss18fv7l4hsqr9n8d-ocaml4.06.1-zmq-lwt-20180726...
/nix/store/c6xd0kixaz2qmq4ss18fv7l4hsqr9n8d-ocaml4.06.1-zmq-lwt-20180726
```
