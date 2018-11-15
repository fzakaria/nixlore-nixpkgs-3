From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {easyrpg-player,liblcf}: 0.5.3 -> 0.5.4
Date: Thu, 15 Nov 2018 22:00:53 +0000
Message-ID: <50429.c439205977@nixpkgs.nixlore.dev>
In-Reply-To: <50429@nixpkgs.nixlore.dev>
References: <50429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50429#issuecomment-439205977
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50429&attempt_id=1dd69705-1c8b-4faf-a67f-f4bcfd31d063)

Attempted: easyrpg-player, liblcf

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/vanmc8k2a5n0c0bn2jx7lbcnh2irpwqk-easyrpg-player-0.5.4
shrinking /nix/store/vanmc8k2a5n0c0bn2jx7lbcnh2irpwqk-easyrpg-player-0.5.4/bin/easyrpg-player
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vanmc8k2a5n0c0bn2jx7lbcnh2irpwqk-easyrpg-player-0.5.4/bin
patching script interpreter paths in /nix/store/vanmc8k2a5n0c0bn2jx7lbcnh2irpwqk-easyrpg-player-0.5.4
checking for references to /build in /nix/store/vanmc8k2a5n0c0bn2jx7lbcnh2irpwqk-easyrpg-player-0.5.4...
/nix/store/vanmc8k2a5n0c0bn2jx7lbcnh2irpwqk-easyrpg-player-0.5.4
/nix/store/s1sk8r9mqkhbf5sgazph6amw0hh1xpyx-liblcf-0.5.4
```
