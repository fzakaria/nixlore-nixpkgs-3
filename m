From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qmlbox2d and gcompris: do not fix Qt version to 5.9 [WIP]
Date: Thu, 03 May 2018 16:03:48 +0000
Message-ID: <39932.c386347349@nixpkgs.nixlore.dev>
In-Reply-To: <39932@nixpkgs.nixlore.dev>
References: <39932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39932#issuecomment-386347349
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39932&attempt_id=680093df-ec67-466f-9bd2-e09588f7052a)

Attempted: gcompris

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/wcfqnxpj3fdxn2g4ksvcy69i4cs9qv4q-gcompris-0.90
shrinking /nix/store/wcfqnxpj3fdxn2g4ksvcy69i4cs9qv4q-gcompris-0.90/bin/.gcompris-qt-wrapped
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/wcfqnxpj3fdxn2g4ksvcy69i4cs9qv4q-gcompris-0.90/bin
patching script interpreter paths in /nix/store/wcfqnxpj3fdxn2g4ksvcy69i4cs9qv4q-gcompris-0.90
checking for references to /build in /nix/store/wcfqnxpj3fdxn2g4ksvcy69i4cs9qv4q-gcompris-0.90...
postPatchMkspecs
postPatchMkspecs
```
