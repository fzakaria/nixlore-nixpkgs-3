From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] safeeyes: 2.0.2 -> 2.0.5
Date: Fri, 20 Apr 2018 06:26:34 +0000
Message-ID: <39190.c382992784@nixpkgs.nixlore.dev>
In-Reply-To: <39190@nixpkgs.nixlore.dev>
References: <39190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39190#issuecomment-382992784
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39190&attempt_id=e6581670-16d4-429b-878b-d081aa960454)

Attempted: safeeyes

Partial log (click to expand)
```
glibPreFixupPhase
hicolorPreFixupPhase
post-installation fixup
Wrapping program /nix/store/kk15i8x0w62ys0iiafpb7ll0zwkwlw3d-safeeyes-2.0.5/bin/safeeyes
shrinking RPATHs of ELF executables and libraries in /nix/store/kk15i8x0w62ys0iiafpb7ll0zwkwlw3d-safeeyes-2.0.5
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/kk15i8x0w62ys0iiafpb7ll0zwkwlw3d-safeeyes-2.0.5/lib  /nix/store/kk15i8x0w62ys0iiafpb7ll0zwkwlw3d-safeeyes-2.0.5/bin
patching script interpreter paths in /nix/store/kk15i8x0w62ys0iiafpb7ll0zwkwlw3d-safeeyes-2.0.5
checking for references to /build in /nix/store/kk15i8x0w62ys0iiafpb7ll0zwkwlw3d-safeeyes-2.0.5...
wrapping `/nix/store/kk15i8x0w62ys0iiafpb7ll0zwkwlw3d-safeeyes-2.0.5/bin/.safeeyes-wrapped'...
```
