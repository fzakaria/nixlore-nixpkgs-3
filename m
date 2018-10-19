From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] harfbuzz: 1.9.0 -> 2.0.0
Date: Fri, 19 Oct 2018 12:17:24 +0000
Message-ID: <48703.c431343646@nixpkgs.nixlore.dev>
In-Reply-To: <48703@nixpkgs.nixlore.dev>
References: <48703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48703#issuecomment-431343646
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48703&attempt_id=1f0e3e6a-fcf3-45cb-b83d-6af9fd838ec5)

Attempted: harfbuzz

Partial log (click to expand)
```
checking for references to /build in /nix/store/zld2i9rwq5mbswql97kk17q6n8ca0q1g-harfbuzz-2.0.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/x5xfjnbnyamswnf6igfq2q66vgdrc3b7-harfbuzz-2.0.0-dev
shrinking /nix/store/x5xfjnbnyamswnf6igfq2q66vgdrc3b7-harfbuzz-2.0.0-dev/bin/hb-ot-shape-closure
shrinking /nix/store/x5xfjnbnyamswnf6igfq2q66vgdrc3b7-harfbuzz-2.0.0-dev/bin/hb-subset
shrinking /nix/store/x5xfjnbnyamswnf6igfq2q66vgdrc3b7-harfbuzz-2.0.0-dev/bin/hb-shape
shrinking /nix/store/x5xfjnbnyamswnf6igfq2q66vgdrc3b7-harfbuzz-2.0.0-dev/bin/hb-view
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/x5xfjnbnyamswnf6igfq2q66vgdrc3b7-harfbuzz-2.0.0-dev/lib  /nix/store/x5xfjnbnyamswnf6igfq2q66vgdrc3b7-harfbuzz-2.0.0-dev/bin
patching script interpreter paths in /nix/store/x5xfjnbnyamswnf6igfq2q66vgdrc3b7-harfbuzz-2.0.0-dev
checking for references to /build in /nix/store/x5xfjnbnyamswnf6igfq2q66vgdrc3b7-harfbuzz-2.0.0-dev...
```
