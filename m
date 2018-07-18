From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scantailor-advanced: 1.0.15 -> 1.0.16
Date: Wed, 18 Jul 2018 00:02:25 +0000
Message-ID: <43653.c405765666@nixpkgs.nixlore.dev>
In-Reply-To: <43653@nixpkgs.nixlore.dev>
References: <43653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43653#issuecomment-405765666
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43653&attempt_id=92d6aa1c-21f7-4fad-8478-0757ca51b242)

Attempted: scantailor-advanced

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/yli319d9yzm461jrz0pyc05z88zn880g-scantailor-advanced-1.0.16
shrinking /nix/store/yli319d9yzm461jrz0pyc05z88zn880g-scantailor-advanced-1.0.16/bin/scantailor
strip is /nix/store/90vmpr41dzsx350k5argycaf693hnl1l-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/yli319d9yzm461jrz0pyc05z88zn880g-scantailor-advanced-1.0.16/bin
patching script interpreter paths in /nix/store/yli319d9yzm461jrz0pyc05z88zn880g-scantailor-advanced-1.0.16
checking for references to /build in /nix/store/yli319d9yzm461jrz0pyc05z88zn880g-scantailor-advanced-1.0.16...
postPatchMkspecs
postPatchMkspecs
/nix/store/yli319d9yzm461jrz0pyc05z88zn880g-scantailor-advanced-1.0.16
```
