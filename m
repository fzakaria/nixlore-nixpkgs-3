From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octave: 4.2.2 -> 4.4.1
Date: Fri, 28 Sep 2018 09:28:32 +0000
Message-ID: <47391.c425378455@nixpkgs.nixlore.dev>
In-Reply-To: <47391@nixpkgs.nixlore.dev>
References: <47391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47391#issuecomment-425378455
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47391&attempt_id=88d45a09-581a-4b7e-ab0a-b90c00b29a17)

Attempted: octave

Partial log (click to expand)
```
shrinking /nix/store/8bs4h3f38wh9ml5dfy3dm0qpb0xklmc2-octave-4.4.1/lib/octave/4.4.1/oct/x86_64-pc-linux-gnu/__init_fltk__.oct
shrinking /nix/store/8bs4h3f38wh9ml5dfy3dm0qpb0xklmc2-octave-4.4.1/lib/octave/4.4.1/oct/x86_64-pc-linux-gnu/__delaunayn__.oct
shrinking /nix/store/8bs4h3f38wh9ml5dfy3dm0qpb0xklmc2-octave-4.4.1/lib/octave/4.4.1/oct/x86_64-pc-linux-gnu/__ode15__.oct
shrinking /nix/store/8bs4h3f38wh9ml5dfy3dm0qpb0xklmc2-octave-4.4.1/lib/octave/4.4.1/liboctave.so.6.0.0
gzipping man pages under /nix/store/8bs4h3f38wh9ml5dfy3dm0qpb0xklmc2-octave-4.4.1/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8bs4h3f38wh9ml5dfy3dm0qpb0xklmc2-octave-4.4.1/lib  /nix/store/8bs4h3f38wh9ml5dfy3dm0qpb0xklmc2-octave-4.4.1/libexec  /nix/store/8bs4h3f38wh9ml5dfy3dm0qpb0xklmc2-octave-4.4.1/bin
patching script interpreter paths in /nix/store/8bs4h3f38wh9ml5dfy3dm0qpb0xklmc2-octave-4.4.1
checking for references to /build in /nix/store/8bs4h3f38wh9ml5dfy3dm0qpb0xklmc2-octave-4.4.1...
/nix/store/8bs4h3f38wh9ml5dfy3dm0qpb0xklmc2-octave-4.4.1
```
