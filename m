From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnuplot: 5.2.4 -> 5.2.5
Date: Mon, 08 Oct 2018 15:55:37 +0000
Message-ID: <48056.c427887624@nixpkgs.nixlore.dev>
In-Reply-To: <48056@nixpkgs.nixlore.dev>
References: <48056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48056#issuecomment-427887624
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48056&attempt_id=19c24213-0bf3-44c2-8553-d2060e1d9109)

Attempted: gnuplot

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/bjhqicdb8khclj1lzn7fh2k4x1vri6h6-gnuplot-5.2.5
shrinking /nix/store/bjhqicdb8khclj1lzn7fh2k4x1vri6h6-gnuplot-5.2.5/bin/.gnuplot-wrapped
shrinking /nix/store/bjhqicdb8khclj1lzn7fh2k4x1vri6h6-gnuplot-5.2.5/libexec/gnuplot/5.2/gnuplot_x11
gzipping man pages under /nix/store/bjhqicdb8khclj1lzn7fh2k4x1vri6h6-gnuplot-5.2.5/share/man/
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/bjhqicdb8khclj1lzn7fh2k4x1vri6h6-gnuplot-5.2.5/libexec  /nix/store/bjhqicdb8khclj1lzn7fh2k4x1vri6h6-gnuplot-5.2.5/bin
patching script interpreter paths in /nix/store/bjhqicdb8khclj1lzn7fh2k4x1vri6h6-gnuplot-5.2.5
checking for references to /build in /nix/store/bjhqicdb8khclj1lzn7fh2k4x1vri6h6-gnuplot-5.2.5...
```
