From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goxel: don't save imgui.ini to working directory
Date: Tue, 01 May 2018 09:03:42 +0000
Message-ID: <39801.c385629641@nixpkgs.nixlore.dev>
In-Reply-To: <39801@nixpkgs.nixlore.dev>
References: <39801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39801#issuecomment-385629641
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39801&attempt_id=c8c971f0-1e5c-4ff2-bcfe-6eed3f7f1cb5)

Attempted: goxel

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
Wrapping program /nix/store/bvingb57pk21hw096vwlcy5i70mkb368-goxel-0.8.0/bin/goxel
shrinking RPATHs of ELF executables and libraries in /nix/store/bvingb57pk21hw096vwlcy5i70mkb368-goxel-0.8.0
shrinking /nix/store/bvingb57pk21hw096vwlcy5i70mkb368-goxel-0.8.0/bin/.goxel-wrapped
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/bvingb57pk21hw096vwlcy5i70mkb368-goxel-0.8.0/bin
patching script interpreter paths in /nix/store/bvingb57pk21hw096vwlcy5i70mkb368-goxel-0.8.0
checking for references to /build in /nix/store/bvingb57pk21hw096vwlcy5i70mkb368-goxel-0.8.0...
/nix/store/bvingb57pk21hw096vwlcy5i70mkb368-goxel-0.8.0
```
