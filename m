From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] harfbuzz: 2.0.0 -> 2.1.0
Date: Thu, 01 Nov 2018 17:35:26 +0000
Message-ID: <49599.c435121363@nixpkgs.nixlore.dev>
In-Reply-To: <49599@nixpkgs.nixlore.dev>
References: <49599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49599#issuecomment-435121363
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49599&attempt_id=9d006307-1062-4316-82d6-cb820c68b57a)

Attempted: harfbuzz

Partial log (click to expand)
```
checking for references to /build in /nix/store/3x9gh5dhkfkb7klmal3i6lnq7n97b1v4-harfbuzz-2.1.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/p0mf6qqdablk43zravkm6i6y0f03vi59-harfbuzz-2.1.0-dev
shrinking /nix/store/p0mf6qqdablk43zravkm6i6y0f03vi59-harfbuzz-2.1.0-dev/bin/hb-ot-shape-closure
shrinking /nix/store/p0mf6qqdablk43zravkm6i6y0f03vi59-harfbuzz-2.1.0-dev/bin/hb-subset
shrinking /nix/store/p0mf6qqdablk43zravkm6i6y0f03vi59-harfbuzz-2.1.0-dev/bin/hb-shape
shrinking /nix/store/p0mf6qqdablk43zravkm6i6y0f03vi59-harfbuzz-2.1.0-dev/bin/hb-view
strip is /nix/store/qjrnv0qw44bw1hc23zhfh26xd1c25dfs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/p0mf6qqdablk43zravkm6i6y0f03vi59-harfbuzz-2.1.0-dev/lib  /nix/store/p0mf6qqdablk43zravkm6i6y0f03vi59-harfbuzz-2.1.0-dev/bin
patching script interpreter paths in /nix/store/p0mf6qqdablk43zravkm6i6y0f03vi59-harfbuzz-2.1.0-dev
checking for references to /build in /nix/store/p0mf6qqdablk43zravkm6i6y0f03vi59-harfbuzz-2.1.0-dev...
```
