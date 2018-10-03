From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] duc: 1.4.3 -> 1.4.4
Date: Wed, 03 Oct 2018 22:29:37 +0000
Message-ID: <47824.c426825042@nixpkgs.nixlore.dev>
In-Reply-To: <47824@nixpkgs.nixlore.dev>
References: <47824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47824#issuecomment-426825042
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47824&attempt_id=cd2d8612-baf4-44d5-a1b2-fdeee810853e)

Attempted: duc

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/qa1lhhn8s72jpcm2gfpj0za9pgw2hqjw-duc-1.4.4
shrinking /nix/store/qa1lhhn8s72jpcm2gfpj0za9pgw2hqjw-duc-1.4.4/bin/duc
gzipping man pages under /nix/store/qa1lhhn8s72jpcm2gfpj0za9pgw2hqjw-duc-1.4.4/share/man/
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/qa1lhhn8s72jpcm2gfpj0za9pgw2hqjw-duc-1.4.4/bin
patching script interpreter paths in /nix/store/qa1lhhn8s72jpcm2gfpj0za9pgw2hqjw-duc-1.4.4
checking for references to /build in /nix/store/qa1lhhn8s72jpcm2gfpj0za9pgw2hqjw-duc-1.4.4...
/nix/store/qa1lhhn8s72jpcm2gfpj0za9pgw2hqjw-duc-1.4.4
```
