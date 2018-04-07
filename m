From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] harfbuzz: 1.7.5 -> 1.7.6
Date: Sat, 07 Apr 2018 21:46:04 +0000
Message-ID: <38555.c379501467@nixpkgs.nixlore.dev>
In-Reply-To: <38555@nixpkgs.nixlore.dev>
References: <38555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38555#issuecomment-379501467
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38555&attempt_id=cc46d6e6-1445-48bf-bb0d-fff8a77a90f5)

Attempted: harfbuzz

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/w0lyajj8y5s7mp4b0dy85gd6agplvdjq-harfbuzz-1.7.6-dev
shrinking /nix/store/w0lyajj8y5s7mp4b0dy85gd6agplvdjq-harfbuzz-1.7.6-dev/bin/hb-ot-shape-closure
shrinking /nix/store/w0lyajj8y5s7mp4b0dy85gd6agplvdjq-harfbuzz-1.7.6-dev/bin/hb-subset
shrinking /nix/store/w0lyajj8y5s7mp4b0dy85gd6agplvdjq-harfbuzz-1.7.6-dev/bin/hb-shape
shrinking /nix/store/w0lyajj8y5s7mp4b0dy85gd6agplvdjq-harfbuzz-1.7.6-dev/bin/hb-view
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/w0lyajj8y5s7mp4b0dy85gd6agplvdjq-harfbuzz-1.7.6-dev/lib  /nix/store/w0lyajj8y5s7mp4b0dy85gd6agplvdjq-harfbuzz-1.7.6-dev/bin
patching script interpreter paths in /nix/store/w0lyajj8y5s7mp4b0dy85gd6agplvdjq-harfbuzz-1.7.6-dev
checking for references to /build in /nix/store/w0lyajj8y5s7mp4b0dy85gd6agplvdjq-harfbuzz-1.7.6-dev...
/nix/store/p0mbawgk2bgb7cmk8jig3bc4bknq7xcg-harfbuzz-1.7.6
```
