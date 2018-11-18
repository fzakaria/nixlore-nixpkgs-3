From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] harfbuzz: 2.1.0 -> 2.1.3
Date: Sun, 18 Nov 2018 01:09:41 +0000
Message-ID: <50535.c439659660@nixpkgs.nixlore.dev>
In-Reply-To: <50535@nixpkgs.nixlore.dev>
References: <50535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50535#issuecomment-439659660
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50535&attempt_id=ebd66088-9772-4edb-92e1-bc5211b702d9)

Attempted: harfbuzz

Partial log (click to expand)
```
checking for references to /build/ in /nix/store/xyc4bi55xpwvlm0m9jcqsg6vc65bm0w2-harfbuzz-2.1.3...
shrinking RPATHs of ELF executables and libraries in /nix/store/q69qy5n75j4l0q8yhkgaqsadbv16qa0c-harfbuzz-2.1.3-dev
shrinking /nix/store/q69qy5n75j4l0q8yhkgaqsadbv16qa0c-harfbuzz-2.1.3-dev/bin/hb-ot-shape-closure
shrinking /nix/store/q69qy5n75j4l0q8yhkgaqsadbv16qa0c-harfbuzz-2.1.3-dev/bin/hb-subset
shrinking /nix/store/q69qy5n75j4l0q8yhkgaqsadbv16qa0c-harfbuzz-2.1.3-dev/bin/hb-shape
shrinking /nix/store/q69qy5n75j4l0q8yhkgaqsadbv16qa0c-harfbuzz-2.1.3-dev/bin/hb-view
strip is /nix/store/1jprj383qnzd50vn8qq3a0id6a08a9fi-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/q69qy5n75j4l0q8yhkgaqsadbv16qa0c-harfbuzz-2.1.3-dev/lib  /nix/store/q69qy5n75j4l0q8yhkgaqsadbv16qa0c-harfbuzz-2.1.3-dev/bin
patching script interpreter paths in /nix/store/q69qy5n75j4l0q8yhkgaqsadbv16qa0c-harfbuzz-2.1.3-dev
checking for references to /build/ in /nix/store/q69qy5n75j4l0q8yhkgaqsadbv16qa0c-harfbuzz-2.1.3-dev...
```
