From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mlt: 6.8.0 -> 6.10.0
Date: Wed, 11 Jul 2018 09:10:22 +0000
Message-ID: <43331.c404100232@nixpkgs.nixlore.dev>
In-Reply-To: <43331@nixpkgs.nixlore.dev>
References: <43331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43331#issuecomment-404100232
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43331&attempt_id=50d32303-d119-429e-8e01-4fd5cbdaa77c)

Attempted: mlt

Partial log (click to expand)
```
shrinking /nix/store/ixycppmcqml5dl8kqzkbbn2mx4b359dw-mlt-6.10.0/lib/mlt/libmltnormalize.so
shrinking /nix/store/ixycppmcqml5dl8kqzkbbn2mx4b359dw-mlt-6.10.0/lib/mlt/libmltopengl.so
shrinking /nix/store/ixycppmcqml5dl8kqzkbbn2mx4b359dw-mlt-6.10.0/lib/mlt/libmltsox.so
shrinking /nix/store/ixycppmcqml5dl8kqzkbbn2mx4b359dw-mlt-6.10.0/lib/mlt/libmltkdenlive.so
shrinking /nix/store/ixycppmcqml5dl8kqzkbbn2mx4b359dw-mlt-6.10.0/lib/mlt/libmltplusgpl.so
shrinking /nix/store/ixycppmcqml5dl8kqzkbbn2mx4b359dw-mlt-6.10.0/lib/mlt/libmltgtk2.so
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ixycppmcqml5dl8kqzkbbn2mx4b359dw-mlt-6.10.0/lib  /nix/store/ixycppmcqml5dl8kqzkbbn2mx4b359dw-mlt-6.10.0/bin
patching script interpreter paths in /nix/store/ixycppmcqml5dl8kqzkbbn2mx4b359dw-mlt-6.10.0
checking for references to /build in /nix/store/ixycppmcqml5dl8kqzkbbn2mx4b359dw-mlt-6.10.0...
```
