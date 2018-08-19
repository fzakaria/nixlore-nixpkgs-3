From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] feedgnuplot: fix build
Date: Sun, 19 Aug 2018 18:22:22 +0000
Message-ID: <45338.c414145669@nixpkgs.nixlore.dev>
In-Reply-To: <45338@nixpkgs.nixlore.dev>
References: <45338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45338#issuecomment-414145669
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45338&attempt_id=fb1edbc5-824e-426a-ac63-3cc2d69c3abe)

Attempted: feedgnuplot

Partial log (click to expand)
```
Installing /nix/store/kqwijbvdpz8k02qxyv5fv8q309a12r0s-perl5.28.0-feedgnuplot-1.49/share/man/man1/feedgnuplot.1
Installing /nix/store/kqwijbvdpz8k02qxyv5fv8q309a12r0s-perl5.28.0-feedgnuplot-1.49/bin/feedgnuplot
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/kqwijbvdpz8k02qxyv5fv8q309a12r0s-perl5.28.0-feedgnuplot-1.49
gzipping man pages under /nix/store/kqwijbvdpz8k02qxyv5fv8q309a12r0s-perl5.28.0-feedgnuplot-1.49/share/man/
strip is /nix/store/4md2i310zklkkl5j41yw70gcwgn4kav5-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/kqwijbvdpz8k02qxyv5fv8q309a12r0s-perl5.28.0-feedgnuplot-1.49/lib  /nix/store/kqwijbvdpz8k02qxyv5fv8q309a12r0s-perl5.28.0-feedgnuplot-1.49/bin
patching script interpreter paths in /nix/store/kqwijbvdpz8k02qxyv5fv8q309a12r0s-perl5.28.0-feedgnuplot-1.49
checking for references to /build in /nix/store/kqwijbvdpz8k02qxyv5fv8q309a12r0s-perl5.28.0-feedgnuplot-1.49...
/nix/store/kqwijbvdpz8k02qxyv5fv8q309a12r0s-perl5.28.0-feedgnuplot-1.49
```
