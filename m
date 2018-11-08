From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spoofer: 1.3.3 -> 1.4.0
Date: Thu, 08 Nov 2018 19:11:05 +0000
Message-ID: <49930.c437120044@nixpkgs.nixlore.dev>
In-Reply-To: <49930@nixpkgs.nixlore.dev>
References: <49930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49930#issuecomment-437120044
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49930&attempt_id=98048afc-b9dc-4a02-9ca3-9dbd26000eb3)

Attempted: spoofer

Partial log (click to expand)
```
make[2]: Leaving directory '/build/spoofer-1.4.0'
make[1]: Leaving directory '/build/spoofer-1.4.0'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/yk87nfn2763fcrd3p4a955ml3q0hpb8w-spoofer-1.4.0
shrinking /nix/store/yk87nfn2763fcrd3p4a955ml3q0hpb8w-spoofer-1.4.0/bin/spoofer-prober
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/yk87nfn2763fcrd3p4a955ml3q0hpb8w-spoofer-1.4.0/bin
patching script interpreter paths in /nix/store/yk87nfn2763fcrd3p4a955ml3q0hpb8w-spoofer-1.4.0
checking for references to /build in /nix/store/yk87nfn2763fcrd3p4a955ml3q0hpb8w-spoofer-1.4.0...
/nix/store/yk87nfn2763fcrd3p4a955ml3q0hpb8w-spoofer-1.4.0
```
