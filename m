From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octave: 4.2.2 -> 4.4.1
Date: Wed, 26 Sep 2018 14:42:24 +0000
Message-ID: <47391.c424741873@nixpkgs.nixlore.dev>
In-Reply-To: <47391@nixpkgs.nixlore.dev>
References: <47391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47391#issuecomment-424741873
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47391&attempt_id=45754f06-b27b-483e-a587-ef6e40ab906c)

Attempted: octave

Partial log (click to expand)
```
shrinking /nix/store/8bs4h3f38wh9ml5dfy3dm0qpb0xklmc2-octave-4.4.1/bin/octave-config-4.4.1
shrinking /nix/store/8bs4h3f38wh9ml5dfy3dm0qpb0xklmc2-octave-4.4.1/bin/mkoctfile-4.4.1
shrinking /nix/store/8bs4h3f38wh9ml5dfy3dm0qpb0xklmc2-octave-4.4.1/bin/octave-cli-4.4.1
shrinking /nix/store/8bs4h3f38wh9ml5dfy3dm0qpb0xklmc2-octave-4.4.1/bin/octave-4.4.1
gzipping man pages under /nix/store/8bs4h3f38wh9ml5dfy3dm0qpb0xklmc2-octave-4.4.1/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8bs4h3f38wh9ml5dfy3dm0qpb0xklmc2-octave-4.4.1/lib  /nix/store/8bs4h3f38wh9ml5dfy3dm0qpb0xklmc2-octave-4.4.1/libexec  /nix/store/8bs4h3f38wh9ml5dfy3dm0qpb0xklmc2-octave-4.4.1/bin
patching script interpreter paths in /nix/store/8bs4h3f38wh9ml5dfy3dm0qpb0xklmc2-octave-4.4.1
checking for references to /build in /nix/store/8bs4h3f38wh9ml5dfy3dm0qpb0xklmc2-octave-4.4.1...
/nix/store/8bs4h3f38wh9ml5dfy3dm0qpb0xklmc2-octave-4.4.1
```
