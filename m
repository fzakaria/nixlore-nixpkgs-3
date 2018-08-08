From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keybase: 2.1.0 -> 2.5.0
Date: Wed, 08 Aug 2018 22:37:53 +0000
Message-ID: <44698.c411575811@nixpkgs.nixlore.dev>
In-Reply-To: <44698@nixpkgs.nixlore.dev>
References: <44698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44698#issuecomment-411575811
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44698&attempt_id=a66d03e0-e9ad-4e6e-a368-30ee20488dbd)

Attempted: keybase

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/50d9bwaiqb6macza0xxh3k3rm0xyrr1n-keybase-2.5.0-bin
shrinking /nix/store/50d9bwaiqb6macza0xxh3k3rm0xyrr1n-keybase-2.5.0-bin/bin/keybase
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/50d9bwaiqb6macza0xxh3k3rm0xyrr1n-keybase-2.5.0-bin/bin
patching script interpreter paths in /nix/store/50d9bwaiqb6macza0xxh3k3rm0xyrr1n-keybase-2.5.0-bin
checking for references to /build in /nix/store/50d9bwaiqb6macza0xxh3k3rm0xyrr1n-keybase-2.5.0-bin...
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
/nix/store/50d9bwaiqb6macza0xxh3k3rm0xyrr1n-keybase-2.5.0-bin
```
