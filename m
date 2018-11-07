From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libaccounts-glib: 1.23 -> 1.24
Date: Wed, 07 Nov 2018 22:24:19 +0000
Message-ID: <49887.c436800106@nixpkgs.nixlore.dev>
In-Reply-To: <49887@nixpkgs.nixlore.dev>
References: <49887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49887#issuecomment-436800106
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49887&attempt_id=b1d16610-829f-49c2-affc-b3de7d65e528)

Attempted: gnome3.evolution-data-server

Partial log (click to expand)
```
shrinking /nix/store/d1msp1jsfdmh8rc41rzlb80gd99rbfs9-evolution-data-server-3.28.5/lib/evolution-data-server/addressbook-backends/libebookbackendfile.so
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/d1msp1jsfdmh8rc41rzlb80gd99rbfs9-evolution-data-server-3.28.5/lib  /nix/store/d1msp1jsfdmh8rc41rzlb80gd99rbfs9-evolution-data-server-3.28.5/libexec
patching script interpreter paths in /nix/store/d1msp1jsfdmh8rc41rzlb80gd99rbfs9-evolution-data-server-3.28.5
checking for references to /build in /nix/store/d1msp1jsfdmh8rc41rzlb80gd99rbfs9-evolution-data-server-3.28.5...
shrinking RPATHs of ELF executables and libraries in /nix/store/mkcsw8d1b5l1rpxv81sqzh1iv9lld8q1-evolution-data-server-3.28.5-dev
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/mkcsw8d1b5l1rpxv81sqzh1iv9lld8q1-evolution-data-server-3.28.5-dev/lib
patching script interpreter paths in /nix/store/mkcsw8d1b5l1rpxv81sqzh1iv9lld8q1-evolution-data-server-3.28.5-dev
checking for references to /build in /nix/store/mkcsw8d1b5l1rpxv81sqzh1iv9lld8q1-evolution-data-server-3.28.5-dev...
```
