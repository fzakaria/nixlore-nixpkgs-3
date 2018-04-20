From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gzdoom: 3.3.0 -> 3.3.2
Date: Fri, 20 Apr 2018 12:35:35 +0000
Message-ID: <39237.c383081885@nixpkgs.nixlore.dev>
In-Reply-To: <39237@nixpkgs.nixlore.dev>
References: <39237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39237#issuecomment-383081885
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39237&attempt_id=fc0e538f-32a3-414c-a35f-bf2a9926a9e5)

Attempted: gzdoom

Partial log (click to expand)
```
/build/source/build/gzdoom.pk3 contains 684 files (updated 684)
[100%] Built target gzdoom_pk3
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/zv856axqy6bna0vpgramgaglz02nb8rh-gzdoom-3.3.2
shrinking /nix/store/zv856axqy6bna0vpgramgaglz02nb8rh-gzdoom-3.3.2/lib/gzdoom/gzdoom
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/zv856axqy6bna0vpgramgaglz02nb8rh-gzdoom-3.3.2/lib  /nix/store/zv856axqy6bna0vpgramgaglz02nb8rh-gzdoom-3.3.2/bin
patching script interpreter paths in /nix/store/zv856axqy6bna0vpgramgaglz02nb8rh-gzdoom-3.3.2
checking for references to /build in /nix/store/zv856axqy6bna0vpgramgaglz02nb8rh-gzdoom-3.3.2...
```
