From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] udisks: 2.7.7 -> 2.8.0
Date: Fri, 24 Aug 2018 02:38:03 +0000
Message-ID: <45533.c415633430@nixpkgs.nixlore.dev>
In-Reply-To: <45533@nixpkgs.nixlore.dev>
References: <45533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45533#issuecomment-415633430
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45533&attempt_id=6f3c9208-e4de-45e4-ad62-c7a7e6139801)

Attempted: udisks

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/nba3w9mna5p76fav4k9mm7m2fvga3z4f-udisks-2.8.0-dev
/nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip is /nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip
stripping (with command /nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip and flags -S) in /nix/store/nba3w9mna5p76fav4k9mm7m2fvga3z4f-udisks-2.8.0-dev/lib
patching script interpreter paths in /nix/store/nba3w9mna5p76fav4k9mm7m2fvga3z4f-udisks-2.8.0-dev
checking for references to /build in /nix/store/nba3w9mna5p76fav4k9mm7m2fvga3z4f-udisks-2.8.0-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/vy1nv7x52wfzdkpkf8g5fngnm08fjw5l-udisks-2.8.0-devdoc
/nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip is /nix/store/8wl4dykwswy42wxj671b6k7vk2ydxg86-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/vy1nv7x52wfzdkpkf8g5fngnm08fjw5l-udisks-2.8.0-devdoc
checking for references to /build in /nix/store/vy1nv7x52wfzdkpkf8g5fngnm08fjw5l-udisks-2.8.0-devdoc...
/nix/store/9crzfwd66rbmx1dvaws49viin1bp3q8h-udisks-2.8.0
```
