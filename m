From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] subsurface: 4.7.5 -> 4.8.1
Date: Sun, 26 Aug 2018 06:31:04 +0000
Message-ID: <45640.c416017318@nixpkgs.nixlore.dev>
In-Reply-To: <45640@nixpkgs.nixlore.dev>
References: <45640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45640#issuecomment-416017318
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45640&attempt_id=ed95959f-ecb6-4e44-aee2-0ced27460737)

Attempted: subsurface

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/jmjip7xgnc5p57lpsqv8anq849zr1c6q-subsurface-4.8.1
shrinking /nix/store/jmjip7xgnc5p57lpsqv8anq849zr1c6q-subsurface-4.8.1/bin/.subsurface-wrapped
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jmjip7xgnc5p57lpsqv8anq849zr1c6q-subsurface-4.8.1/bin
patching script interpreter paths in /nix/store/jmjip7xgnc5p57lpsqv8anq849zr1c6q-subsurface-4.8.1
checking for references to /build in /nix/store/jmjip7xgnc5p57lpsqv8anq849zr1c6q-subsurface-4.8.1...
postPatchMkspecs
/nix/store/jmjip7xgnc5p57lpsqv8anq849zr1c6q-subsurface-4.8.1
```
