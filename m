From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] keybinder3: 0.3.0 -> 0.3.2
Date: Thu, 22 Nov 2018 15:54:29 +0000
Message-ID: <50718.c441069984@nixpkgs.nixlore.dev>
In-Reply-To: <50718@nixpkgs.nixlore.dev>
References: <50718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50718#issuecomment-441069984
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50718&attempt_id=6347f0d0-bdb4-4bf8-a61d-f0eb50e33bc5)

Attempted: keybinder3

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source'
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/0713xrslzmqfyd4spcgcg4qrljl46777-keybinder3-0.3.2
shrinking /nix/store/0713xrslzmqfyd4spcgcg4qrljl46777-keybinder3-0.3.2/lib/libkeybinder-3.0.so.0.0.0
strip is /nix/store/6dpnd5aniypn8124mmy8f88s4mq2zl07-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0713xrslzmqfyd4spcgcg4qrljl46777-keybinder3-0.3.2/lib
patching script interpreter paths in /nix/store/0713xrslzmqfyd4spcgcg4qrljl46777-keybinder3-0.3.2
checking for references to /build in /nix/store/0713xrslzmqfyd4spcgcg4qrljl46777-keybinder3-0.3.2...
/nix/store/0713xrslzmqfyd4spcgcg4qrljl46777-keybinder3-0.3.2
```
