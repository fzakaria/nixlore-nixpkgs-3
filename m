From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krita: refactor to fix build on aarch64
Date: Sat, 01 Sep 2018 17:32:28 +0000
Message-ID: <45906.c417875155@nixpkgs.nixlore.dev>
In-Reply-To: <45906@nixpkgs.nixlore.dev>
References: <45906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45906#issuecomment-417875155
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45906&attempt_id=24e5e9ad-0ec6-429f-8474-eac2b3372956)

Attempted: krita

Partial log (click to expand)
```
shrinking /nix/store/fvm80s2dl3fh8pf3d16nj5jv5fcby3i3-krita-4.1.1/lib/libkritatextlayout.so.17.0.0
shrinking /nix/store/fvm80s2dl3fh8pf3d16nj5jv5fcby3i3-krita-4.1.1/lib/libkritaimpex.so.17.0.0
shrinking /nix/store/fvm80s2dl3fh8pf3d16nj5jv5fcby3i3-krita-4.1.1/lib/libkritavectorimage.so.17.0.0
shrinking /nix/store/fvm80s2dl3fh8pf3d16nj5jv5fcby3i3-krita-4.1.1/lib/libkritaplugin.so.17.0.0
shrinking /nix/store/fvm80s2dl3fh8pf3d16nj5jv5fcby3i3-krita-4.1.1/lib/libkritalibpaintop.so.17.0.0
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/fvm80s2dl3fh8pf3d16nj5jv5fcby3i3-krita-4.1.1/lib  /nix/store/fvm80s2dl3fh8pf3d16nj5jv5fcby3i3-krita-4.1.1/bin
patching script interpreter paths in /nix/store/fvm80s2dl3fh8pf3d16nj5jv5fcby3i3-krita-4.1.1
checking for references to /build in /nix/store/fvm80s2dl3fh8pf3d16nj5jv5fcby3i3-krita-4.1.1...
postPatchMkspecs
```
