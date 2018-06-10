From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solc: 0.4.23 -> 0.4.24
Date: Sun, 10 Jun 2018 08:30:49 +0000
Message-ID: <41631.c396031396@nixpkgs.nixlore.dev>
In-Reply-To: <41631@nixpkgs.nixlore.dev>
References: <41631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41631#issuecomment-396031396
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41631&attempt_id=d2f50bfb-2c24-4cb9-8752-d4a6c0a46437)

Attempted: solc

Partial log (click to expand)
```
shrinking /nix/store/rqbgs2rqwzsbxrzfi5v42190hsv0r6p1-solc-0.4.24/lib/libdevcore.so
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rqbgs2rqwzsbxrzfi5v42190hsv0r6p1-solc-0.4.24/lib  /nix/store/rqbgs2rqwzsbxrzfi5v42190hsv0r6p1-solc-0.4.24/bin
patching script interpreter paths in /nix/store/rqbgs2rqwzsbxrzfi5v42190hsv0r6p1-solc-0.4.24
checking for references to /build in /nix/store/rqbgs2rqwzsbxrzfi5v42190hsv0r6p1-solc-0.4.24...
shrinking RPATHs of ELF executables and libraries in /nix/store/b54bjaaw46j1jnsab4a3lqixsfjls602-solc-0.4.24-dev
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/b54bjaaw46j1jnsab4a3lqixsfjls602-solc-0.4.24-dev
checking for references to /build in /nix/store/b54bjaaw46j1jnsab4a3lqixsfjls602-solc-0.4.24-dev...
/nix/store/rqbgs2rqwzsbxrzfi5v42190hsv0r6p1-solc-0.4.24
```
