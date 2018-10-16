From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caf: 0.15.7 -> 0.16.0
Date: Tue, 16 Oct 2018 11:49:22 +0000
Message-ID: <48554.c430207106@nixpkgs.nixlore.dev>
In-Reply-To: <48554@nixpkgs.nixlore.dev>
References: <48554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48554#issuecomment-430207106
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48554&attempt_id=66975096-e16b-4273-99f0-75d1476611cc)

Attempted: caf

Partial log (click to expand)
```
-- Installing: /nix/store/rrrkrdv1x8n87vd1nngnbxc69dg5mx9w-actor-framework-0.16.0/share/caf/tools/caf-run.cpp
-- Installing: /nix/store/rrrkrdv1x8n87vd1nngnbxc69dg5mx9w-actor-framework-0.16.0/share/caf/tools/caf-vec.cpp
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/rrrkrdv1x8n87vd1nngnbxc69dg5mx9w-actor-framework-0.16.0
shrinking /nix/store/rrrkrdv1x8n87vd1nngnbxc69dg5mx9w-actor-framework-0.16.0/lib/libcaf_io.so.0.16.0
shrinking /nix/store/rrrkrdv1x8n87vd1nngnbxc69dg5mx9w-actor-framework-0.16.0/lib/libcaf_core.so.0.16.0
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rrrkrdv1x8n87vd1nngnbxc69dg5mx9w-actor-framework-0.16.0/lib
patching script interpreter paths in /nix/store/rrrkrdv1x8n87vd1nngnbxc69dg5mx9w-actor-framework-0.16.0
checking for references to /build in /nix/store/rrrkrdv1x8n87vd1nngnbxc69dg5mx9w-actor-framework-0.16.0...
```
