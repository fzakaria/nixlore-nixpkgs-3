From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libaccounts-glib: 1.23 -> 1.24
Date: Wed, 07 Nov 2018 21:54:18 +0000
Message-ID: <49887.c436791561@nixpkgs.nixlore.dev>
In-Reply-To: <49887@nixpkgs.nixlore.dev>
References: <49887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49887#issuecomment-436791561
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49887&attempt_id=6707c7bd-ccde-4ec4-bb6d-1672768d4b4b)

Attempted: libaccounts-glib

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/6khspk7kj4j8i6i27012igs275isc3dc-libaccounts-glib-1.24-devdoc
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/6khspk7kj4j8i6i27012igs275isc3dc-libaccounts-glib-1.24-devdoc
checking for references to /build in /nix/store/6khspk7kj4j8i6i27012igs275isc3dc-libaccounts-glib-1.24-devdoc...
shrinking RPATHs of ELF executables and libraries in /nix/store/8ympgid9i1bw3l2livy6m11zz81z3ahk-libaccounts-glib-1.24-py
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8ympgid9i1bw3l2livy6m11zz81z3ahk-libaccounts-glib-1.24-py/lib
patching script interpreter paths in /nix/store/8ympgid9i1bw3l2livy6m11zz81z3ahk-libaccounts-glib-1.24-py
checking for references to /build in /nix/store/8ympgid9i1bw3l2livy6m11zz81z3ahk-libaccounts-glib-1.24-py...
/nix/store/81a1sr6wxdz1a6r6f3mwx7sd0vxmf6kq-libaccounts-glib-1.24
```
