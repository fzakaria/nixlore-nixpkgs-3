From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libqmatrixclient: 0.2.1 -> 0.3.0.2; quaternion: 0.0.9 -> 0.0.9.2
Date: Thu, 12 Jul 2018 18:06:07 +0000
Message-ID: <43424.c404600198@nixpkgs.nixlore.dev>
In-Reply-To: <43424@nixpkgs.nixlore.dev>
References: <43424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43424#issuecomment-404600198
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43424&attempt_id=b8861500-84bb-4109-a860-4d0eaf52e344)

Attempted: quaternion

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/rgpkkjm1f9hzsqm0id3vhci71r2pzv2x-quaternion-0.0.9.2
shrinking /nix/store/rgpkkjm1f9hzsqm0id3vhci71r2pzv2x-quaternion-0.0.9.2/bin/qmc-example
shrinking /nix/store/rgpkkjm1f9hzsqm0id3vhci71r2pzv2x-quaternion-0.0.9.2/bin/quaternion
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rgpkkjm1f9hzsqm0id3vhci71r2pzv2x-quaternion-0.0.9.2/lib  /nix/store/rgpkkjm1f9hzsqm0id3vhci71r2pzv2x-quaternion-0.0.9.2/bin
patching script interpreter paths in /nix/store/rgpkkjm1f9hzsqm0id3vhci71r2pzv2x-quaternion-0.0.9.2
checking for references to /build in /nix/store/rgpkkjm1f9hzsqm0id3vhci71r2pzv2x-quaternion-0.0.9.2...
postPatchMkspecs
postPatchMkspecs
/nix/store/rgpkkjm1f9hzsqm0id3vhci71r2pzv2x-quaternion-0.0.9.2
```
