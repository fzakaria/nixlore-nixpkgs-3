From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] busybox: 1.28.3 -> 1.28.4
Date: Fri, 25 May 2018 02:17:36 +0000
Message-ID: <41067.c391921145@nixpkgs.nixlore.dev>
In-Reply-To: <41067@nixpkgs.nixlore.dev>
References: <41067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41067#issuecomment-391921145
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41067&attempt_id=a74ee2c6-b82a-4542-86a8-655e9db6393a)

Attempted: busybox

Partial log (click to expand)
```
--------------------------------------------------

post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/9f3diyg9s73pk6ixpdzhkn4mainha50m-busybox-1.28.4
shrinking /nix/store/9f3diyg9s73pk6ixpdzhkn4mainha50m-busybox-1.28.4/bin/busybox
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9f3diyg9s73pk6ixpdzhkn4mainha50m-busybox-1.28.4/bin  /nix/store/9f3diyg9s73pk6ixpdzhkn4mainha50m-busybox-1.28.4/sbin
patching script interpreter paths in /nix/store/9f3diyg9s73pk6ixpdzhkn4mainha50m-busybox-1.28.4
checking for references to /build in /nix/store/9f3diyg9s73pk6ixpdzhkn4mainha50m-busybox-1.28.4...
moving /nix/store/9f3diyg9s73pk6ixpdzhkn4mainha50m-busybox-1.28.4/sbin/* to /nix/store/9f3diyg9s73pk6ixpdzhkn4mainha50m-busybox-1.28.4/bin
```
