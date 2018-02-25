From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cfdg: 3.0.2 -> 3.0.9
Date: Sun, 25 Feb 2018 22:51:48 +0000
Message-ID: <35585.c368352806@nixpkgs.nixlore.dev>
In-Reply-To: <35585@nixpkgs.nixlore.dev>
References: <35585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35585#issuecomment-368352806
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35585&attempt_id=9a0acc86-cbb9-4983-9980-aa186677dbca)

Partial log (click to expand)
```
strip cfdg
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/0fbisqzbc1345g984sm5v0x30m6g7rsm-cfdg-3.0.9
shrinking /nix/store/0fbisqzbc1345g984sm5v0x30m6g7rsm-cfdg-3.0.9/bin/cfdg
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/0fbisqzbc1345g984sm5v0x30m6g7rsm-cfdg-3.0.9/bin 
patching script interpreter paths in /nix/store/0fbisqzbc1345g984sm5v0x30m6g7rsm-cfdg-3.0.9
checking for references to /tmp/nix-build-cfdg-3.0.9.drv-0 in /nix/store/0fbisqzbc1345g984sm5v0x30m6g7rsm-cfdg-3.0.9...
/nix/store/0fbisqzbc1345g984sm5v0x30m6g7rsm-cfdg-3.0.9
```
