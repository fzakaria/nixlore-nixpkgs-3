From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libblockdev: 2.18 -> 2.19
Date: Wed, 22 Aug 2018 10:51:02 +0000
Message-ID: <45193.c414992232@nixpkgs.nixlore.dev>
In-Reply-To: <45193@nixpkgs.nixlore.dev>
References: <45193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45193#issuecomment-414992232
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45193&attempt_id=02ea52c9-b04b-4541-8a3c-bc37af0ae935)

Attempted: udisks2

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/8jpa2qqxsqhvaqrx881mcpjmv7zmn5w5-udisks-2.7.7-dev
/nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip is /nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip
stripping (with command /nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip and flags -S) in /nix/store/8jpa2qqxsqhvaqrx881mcpjmv7zmn5w5-udisks-2.7.7-dev/lib
patching script interpreter paths in /nix/store/8jpa2qqxsqhvaqrx881mcpjmv7zmn5w5-udisks-2.7.7-dev
checking for references to /build in /nix/store/8jpa2qqxsqhvaqrx881mcpjmv7zmn5w5-udisks-2.7.7-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/2m8g0ffwx5pbg0wgc7ckwz99q8m8g248-udisks-2.7.7-devdoc
/nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip is /nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/2m8g0ffwx5pbg0wgc7ckwz99q8m8g248-udisks-2.7.7-devdoc
checking for references to /build in /nix/store/2m8g0ffwx5pbg0wgc7ckwz99q8m8g248-udisks-2.7.7-devdoc...
/nix/store/mz2n0f6ncrjga2aj03qmcgmsk93jhsxp-udisks-2.7.7
```
