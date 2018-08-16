From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update simgrid 3.19.1 -> 3.20 + parallel tests + enable darwin
Date: Thu, 16 Aug 2018 00:58:39 +0000
Message-ID: <42721.c413387648@nixpkgs.nixlore.dev>
In-Reply-To: <42721@nixpkgs.nixlore.dev>
References: <42721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42721#issuecomment-413387648
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42721&attempt_id=4be90673-37b8-421e-b862-23232702e4a6)

Attempted: simgrid

Partial log (click to expand)
```
moving /nix/store/6sqkxqi4x0wzac78yz38va1lpckwl8w4-simgrid-3.20/doc to /nix/store/6sqkxqi4x0wzac78yz38va1lpckwl8w4-simgrid-3.20/share/doc
shrinking RPATHs of ELF executables and libraries in /nix/store/6sqkxqi4x0wzac78yz38va1lpckwl8w4-simgrid-3.20
shrinking /nix/store/6sqkxqi4x0wzac78yz38va1lpckwl8w4-simgrid-3.20/bin/smpimain
shrinking /nix/store/6sqkxqi4x0wzac78yz38va1lpckwl8w4-simgrid-3.20/bin/graphicator
shrinking /nix/store/6sqkxqi4x0wzac78yz38va1lpckwl8w4-simgrid-3.20/lib/libsimgrid.so.3.20
gzipping man pages under /nix/store/6sqkxqi4x0wzac78yz38va1lpckwl8w4-simgrid-3.20/share/man/
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6sqkxqi4x0wzac78yz38va1lpckwl8w4-simgrid-3.20/lib  /nix/store/6sqkxqi4x0wzac78yz38va1lpckwl8w4-simgrid-3.20/bin
patching script interpreter paths in /nix/store/6sqkxqi4x0wzac78yz38va1lpckwl8w4-simgrid-3.20
checking for references to /build in /nix/store/6sqkxqi4x0wzac78yz38va1lpckwl8w4-simgrid-3.20...
```
