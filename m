From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.uranium: 3.4.1 -> 3.5.1
Date: Sun, 18 Nov 2018 20:43:14 +0000
Message-ID: <50584.c439724221@nixpkgs.nixlore.dev>
In-Reply-To: <50584@nixpkgs.nixlore.dev>
References: <50584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50584#issuecomment-439724221
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50584&attempt_id=78f51f28-6b9f-40fc-bc5f-0105aba04800)

Attempted: cura

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/mfrs5nxmqy8bdn8nnn8jb3fxvc7jk63z-cura-3.4.1
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/mfrs5nxmqy8bdn8nnn8jb3fxvc7jk63z-cura-3.4.1/lib  /nix/store/mfrs5nxmqy8bdn8nnn8jb3fxvc7jk63z-cura-3.4.1/bin
patching script interpreter paths in /nix/store/mfrs5nxmqy8bdn8nnn8jb3fxvc7jk63z-cura-3.4.1
/nix/store/mfrs5nxmqy8bdn8nnn8jb3fxvc7jk63z-cura-3.4.1/bin/cura: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/16wqq9ihrkdim3x8xs1lkxa3f4l3p3ir-python3-3.6.6/bin/python3"
checking for references to /build in /nix/store/mfrs5nxmqy8bdn8nnn8jb3fxvc7jk63z-cura-3.4.1...
wrapping `/nix/store/mfrs5nxmqy8bdn8nnn8jb3fxvc7jk63z-cura-3.4.1/bin/cura'...
postPatchMkspecs
postPatchMkspecs
```
