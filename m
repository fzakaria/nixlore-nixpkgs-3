From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {easyrpg-player,liblcf}: 0.5.3 -> 0.5.4
Date: Thu, 15 Nov 2018 22:01:32 +0000
Message-ID: <50429.c439206143@nixpkgs.nixlore.dev>
In-Reply-To: <50429@nixpkgs.nixlore.dev>
References: <50429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50429#issuecomment-439206143
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50429&attempt_id=5a3bfb1b-7f11-4f76-a25d-a8cfae6faea7)

Attempted: easyrpg-player, liblcf

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/q6h7y6pdwk08cpww5z45zjh2mm3naspc-easyrpg-player-0.5.4
shrinking /nix/store/q6h7y6pdwk08cpww5z45zjh2mm3naspc-easyrpg-player-0.5.4/bin/easyrpg-player
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/q6h7y6pdwk08cpww5z45zjh2mm3naspc-easyrpg-player-0.5.4/bin
patching script interpreter paths in /nix/store/q6h7y6pdwk08cpww5z45zjh2mm3naspc-easyrpg-player-0.5.4
checking for references to /build in /nix/store/q6h7y6pdwk08cpww5z45zjh2mm3naspc-easyrpg-player-0.5.4...
/nix/store/q6h7y6pdwk08cpww5z45zjh2mm3naspc-easyrpg-player-0.5.4
/nix/store/chf3nyz30xm99m7kcawb05li3p3ajlzx-liblcf-0.5.4
```
