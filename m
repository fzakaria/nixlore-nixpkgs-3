From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] spdlib: init at 3.3.0
Date: Thu, 23 Aug 2018 09:12:06 +0000
Message-ID: <45446.c415347812@nixpkgs.nixlore.dev>
In-Reply-To: <45446@nixpkgs.nixlore.dev>
References: <45446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45446#issuecomment-415347812
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45446&attempt_id=df8f5ea3-ee29-47db-85c4-9cfcaf32e9e0)

Attempted: LAStools

The following builds were skipped because they don't evaluate on aarch64-linux: spdlib

Partial log (click to expand)
```
shrinking /nix/store/4gdyflhr8rdl4j7qb8b9648593lqikxi-LAStools-180812/bin/las2las
shrinking /nix/store/4gdyflhr8rdl4j7qb8b9648593lqikxi-LAStools-180812/bin/txt2las
shrinking /nix/store/4gdyflhr8rdl4j7qb8b9648593lqikxi-LAStools-180812/bin/lasprecision
shrinking /nix/store/4gdyflhr8rdl4j7qb8b9648593lqikxi-LAStools-180812/bin/lasinfo
shrinking /nix/store/4gdyflhr8rdl4j7qb8b9648593lqikxi-LAStools-180812/bin/laszip
/nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip is /nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip
stripping (with command /nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip and flags -S) in /nix/store/4gdyflhr8rdl4j7qb8b9648593lqikxi-LAStools-180812/lib  /nix/store/4gdyflhr8rdl4j7qb8b9648593lqikxi-LAStools-180812/bin
patching script interpreter paths in /nix/store/4gdyflhr8rdl4j7qb8b9648593lqikxi-LAStools-180812
checking for references to /build in /nix/store/4gdyflhr8rdl4j7qb8b9648593lqikxi-LAStools-180812...
/nix/store/4gdyflhr8rdl4j7qb8b9648593lqikxi-LAStools-180812
```
