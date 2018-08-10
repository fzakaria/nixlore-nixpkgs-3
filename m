From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdbm: avoid a warning on Darwin
Date: Fri, 10 Aug 2018 17:29:54 +0000
Message-ID: <44875.c412151480@nixpkgs.nixlore.dev>
In-Reply-To: <44875@nixpkgs.nixlore.dev>
References: <44875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44875#issuecomment-412151480
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44875&attempt_id=c27d7e8a-9f6e-4e50-bc1c-7c89d7cb9f3d)

Attempted: gdbm

Partial log (click to expand)
```
shrinking /nix/store/hmh2p1f7ryx3fjjc7i6281mjpm87q0fm-gdbm-1.17/bin/gdbm_load
shrinking /nix/store/hmh2p1f7ryx3fjjc7i6281mjpm87q0fm-gdbm-1.17/bin/gdbmtool
shrinking /nix/store/hmh2p1f7ryx3fjjc7i6281mjpm87q0fm-gdbm-1.17/lib/libgdbm_compat.so.4.0.0
shrinking /nix/store/hmh2p1f7ryx3fjjc7i6281mjpm87q0fm-gdbm-1.17/lib/libgdbm.so.6.0.0
gzipping man pages under /nix/store/hmh2p1f7ryx3fjjc7i6281mjpm87q0fm-gdbm-1.17/share/man/
strip is /nix/store/4md2i310zklkkl5j41yw70gcwgn4kav5-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hmh2p1f7ryx3fjjc7i6281mjpm87q0fm-gdbm-1.17/lib  /nix/store/hmh2p1f7ryx3fjjc7i6281mjpm87q0fm-gdbm-1.17/bin
patching script interpreter paths in /nix/store/hmh2p1f7ryx3fjjc7i6281mjpm87q0fm-gdbm-1.17
checking for references to /build in /nix/store/hmh2p1f7ryx3fjjc7i6281mjpm87q0fm-gdbm-1.17...
/nix/store/hmh2p1f7ryx3fjjc7i6281mjpm87q0fm-gdbm-1.17
```
