From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] harfbuzz: 1.9.0 -> 2.0.0
Date: Fri, 19 Oct 2018 12:17:44 +0000
Message-ID: <48703.c431343725@nixpkgs.nixlore.dev>
In-Reply-To: <48703@nixpkgs.nixlore.dev>
References: <48703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48703#issuecomment-431343725
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48703&attempt_id=5c22066e-3538-4ed7-a8ca-870902a5ce3f)

Attempted: harfbuzz

Partial log (click to expand)
```
checking for references to /build in /nix/store/v5aqqdsz32q6h250yz82aja4a3yx3w80-harfbuzz-2.0.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/qgcgsbbxw630ch62512vvqi4217wjgnd-harfbuzz-2.0.0-dev
shrinking /nix/store/qgcgsbbxw630ch62512vvqi4217wjgnd-harfbuzz-2.0.0-dev/bin/hb-shape
shrinking /nix/store/qgcgsbbxw630ch62512vvqi4217wjgnd-harfbuzz-2.0.0-dev/bin/hb-subset
shrinking /nix/store/qgcgsbbxw630ch62512vvqi4217wjgnd-harfbuzz-2.0.0-dev/bin/hb-view
shrinking /nix/store/qgcgsbbxw630ch62512vvqi4217wjgnd-harfbuzz-2.0.0-dev/bin/hb-ot-shape-closure
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/qgcgsbbxw630ch62512vvqi4217wjgnd-harfbuzz-2.0.0-dev/lib  /nix/store/qgcgsbbxw630ch62512vvqi4217wjgnd-harfbuzz-2.0.0-dev/bin
patching script interpreter paths in /nix/store/qgcgsbbxw630ch62512vvqi4217wjgnd-harfbuzz-2.0.0-dev
checking for references to /build in /nix/store/qgcgsbbxw630ch62512vvqi4217wjgnd-harfbuzz-2.0.0-dev...
```
