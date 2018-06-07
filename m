From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nheko: 0.4.2 -> 0.4.3
Date: Thu, 07 Jun 2018 22:24:32 +0000
Message-ID: <41636.c395584863@nixpkgs.nixlore.dev>
In-Reply-To: <41636@nixpkgs.nixlore.dev>
References: <41636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41636#issuecomment-395584863
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41636&attempt_id=abce5ba5-bc9a-4330-9f1e-8057b5a2b7ca)

Attempted: nheko

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/cfvcv0b32a2g40987rn6hvaiqzsah2zi-nheko-0.4.3
shrinking /nix/store/cfvcv0b32a2g40987rn6hvaiqzsah2zi-nheko-0.4.3/bin/nheko
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/cfvcv0b32a2g40987rn6hvaiqzsah2zi-nheko-0.4.3/bin
patching script interpreter paths in /nix/store/cfvcv0b32a2g40987rn6hvaiqzsah2zi-nheko-0.4.3
checking for references to /build in /nix/store/cfvcv0b32a2g40987rn6hvaiqzsah2zi-nheko-0.4.3...
postPatchMkspecs
/nix/store/cfvcv0b32a2g40987rn6hvaiqzsah2zi-nheko-0.4.3
```
