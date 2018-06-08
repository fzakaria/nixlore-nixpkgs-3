From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] harfbuzz-icu: 1.7.6 -> 1.8.0
Date: Fri, 08 Jun 2018 14:14:19 +0000
Message-ID: <41690.c395774099@nixpkgs.nixlore.dev>
In-Reply-To: <41690@nixpkgs.nixlore.dev>
References: <41690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41690#issuecomment-395774099
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41690&attempt_id=6dd58434-cb60-4926-bace-11c926f33ddd)

Attempted: harfbuzz-icu

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/cz1qlwflvnsy48c1spd4nnx3rgqpnhp1-harfbuzz-icu-1.8.0-dev
shrinking /nix/store/cz1qlwflvnsy48c1spd4nnx3rgqpnhp1-harfbuzz-icu-1.8.0-dev/bin/hb-ot-shape-closure
shrinking /nix/store/cz1qlwflvnsy48c1spd4nnx3rgqpnhp1-harfbuzz-icu-1.8.0-dev/bin/hb-subset
shrinking /nix/store/cz1qlwflvnsy48c1spd4nnx3rgqpnhp1-harfbuzz-icu-1.8.0-dev/bin/hb-shape
shrinking /nix/store/cz1qlwflvnsy48c1spd4nnx3rgqpnhp1-harfbuzz-icu-1.8.0-dev/bin/hb-view
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/cz1qlwflvnsy48c1spd4nnx3rgqpnhp1-harfbuzz-icu-1.8.0-dev/lib  /nix/store/cz1qlwflvnsy48c1spd4nnx3rgqpnhp1-harfbuzz-icu-1.8.0-dev/bin
patching script interpreter paths in /nix/store/cz1qlwflvnsy48c1spd4nnx3rgqpnhp1-harfbuzz-icu-1.8.0-dev
checking for references to /build in /nix/store/cz1qlwflvnsy48c1spd4nnx3rgqpnhp1-harfbuzz-icu-1.8.0-dev...
/nix/store/5rbr9g7bppmbgnnpgjd5sadfc1havz88-harfbuzz-icu-1.8.0
```
