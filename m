From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libfm-extra: 1.3.0 -> 1.3.0.2
Date: Mon, 07 May 2018 09:22:11 +0000
Message-ID: <40090.c387009198@nixpkgs.nixlore.dev>
In-Reply-To: <40090@nixpkgs.nixlore.dev>
References: <40090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40090#issuecomment-387009198
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40090&attempt_id=f3dec65f-2976-45e7-b3a9-89e7d069de24)

Attempted: libfm-extra

Partial log (click to expand)
```
glibPreFixupPhase
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/5am33wnj853b12vfyyccsm213yv686kg-libfm-extra-1.3.0.2
shrinking /nix/store/5am33wnj853b12vfyyccsm213yv686kg-libfm-extra-1.3.0.2/lib/libfm-extra.so.4.1.1
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5am33wnj853b12vfyyccsm213yv686kg-libfm-extra-1.3.0.2/lib
patching script interpreter paths in /nix/store/5am33wnj853b12vfyyccsm213yv686kg-libfm-extra-1.3.0.2
checking for references to /build in /nix/store/5am33wnj853b12vfyyccsm213yv686kg-libfm-extra-1.3.0.2...
/nix/store/5am33wnj853b12vfyyccsm213yv686kg-libfm-extra-1.3.0.2
```
