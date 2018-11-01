From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] harfbuzz: 2.0.0 -> 2.1.0
Date: Thu, 01 Nov 2018 16:49:23 +0000
Message-ID: <49599.c435105980@nixpkgs.nixlore.dev>
In-Reply-To: <49599@nixpkgs.nixlore.dev>
References: <49599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49599#issuecomment-435105980
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49599&attempt_id=2a1c535d-6311-49d0-b259-ddf8360899de)

Attempted: harfbuzz

Partial log (click to expand)
```
Moving /nix/store/6m62vf6b0jawaprdz8n0wb7lh9m63ijm-harfbuzz-2.1.0/lib/cmake to /nix/store/g8irddy07v05mil74hy0hmy9wd1p5734-harfbuzz-2.1.0-dev/lib/cmake
rmdir: failed to remove '/nix/store/6m62vf6b0jawaprdz8n0wb7lh9m63ijm-harfbuzz-2.1.0/lib': Directory not empty
Patching '/nix/store/g8irddy07v05mil74hy0hmy9wd1p5734-harfbuzz-2.1.0-dev/lib/pkgconfig/harfbuzz-subset.pc' includedir to output /nix/store/g8irddy07v05mil74hy0hmy9wd1p5734-harfbuzz-2.1.0-dev
Patching '/nix/store/g8irddy07v05mil74hy0hmy9wd1p5734-harfbuzz-2.1.0-dev/lib/pkgconfig/harfbuzz.pc' includedir to output /nix/store/g8irddy07v05mil74hy0hmy9wd1p5734-harfbuzz-2.1.0-dev
strip is /nix/store/hznpk4jw86hsshpnjzsxwcjmsl71bid1-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/6m62vf6b0jawaprdz8n0wb7lh9m63ijm-harfbuzz-2.1.0/lib
patching script interpreter paths in /nix/store/6m62vf6b0jawaprdz8n0wb7lh9m63ijm-harfbuzz-2.1.0
strip is /nix/store/hznpk4jw86hsshpnjzsxwcjmsl71bid1-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/g8irddy07v05mil74hy0hmy9wd1p5734-harfbuzz-2.1.0-dev/lib  /nix/store/g8irddy07v05mil74hy0hmy9wd1p5734-harfbuzz-2.1.0-dev/bin
patching script interpreter paths in /nix/store/g8irddy07v05mil74hy0hmy9wd1p5734-harfbuzz-2.1.0-dev
```
