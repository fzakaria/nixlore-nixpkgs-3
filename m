From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdbm: 1.17 -> 1.18
Date: Fri, 07 Sep 2018 05:57:00 +0000
Message-ID: <46285.c419331502@nixpkgs.nixlore.dev>
In-Reply-To: <46285@nixpkgs.nixlore.dev>
References: <46285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46285#issuecomment-419331502
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46285&attempt_id=7269aa7f-1acd-4c26-bfb2-8b61d7d180a5)

Attempted: gdbm

Partial log (click to expand)
```
shrinking /nix/store/m4qjsbx9sw6phs744rsvm6d95rzbb4iq-gdbm-1.18/lib/libgdbm_compat.so.4.0.0
shrinking /nix/store/m4qjsbx9sw6phs744rsvm6d95rzbb4iq-gdbm-1.18/lib/libgdbm.so.6.0.0
shrinking /nix/store/m4qjsbx9sw6phs744rsvm6d95rzbb4iq-gdbm-1.18/bin/gdbm_load
shrinking /nix/store/m4qjsbx9sw6phs744rsvm6d95rzbb4iq-gdbm-1.18/bin/gdbm_dump
shrinking /nix/store/m4qjsbx9sw6phs744rsvm6d95rzbb4iq-gdbm-1.18/bin/gdbmtool
gzipping man pages under /nix/store/m4qjsbx9sw6phs744rsvm6d95rzbb4iq-gdbm-1.18/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/m4qjsbx9sw6phs744rsvm6d95rzbb4iq-gdbm-1.18/lib  /nix/store/m4qjsbx9sw6phs744rsvm6d95rzbb4iq-gdbm-1.18/bin
patching script interpreter paths in /nix/store/m4qjsbx9sw6phs744rsvm6d95rzbb4iq-gdbm-1.18
checking for references to /build in /nix/store/m4qjsbx9sw6phs744rsvm6d95rzbb4iq-gdbm-1.18...
```
