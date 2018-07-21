From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] poppler_utils: 0.66.0 -> 0.67.0
Date: Sat, 21 Jul 2018 19:59:43 +0000
Message-ID: <43915.c406820167@nixpkgs.nixlore.dev>
In-Reply-To: <43915@nixpkgs.nixlore.dev>
References: <43915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43915#issuecomment-406820167
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43915&attempt_id=f6aed0bb-91b3-48c8-a9ae-e378ddf4e147)

Attempted: poppler_utils

Partial log (click to expand)
```
strip is /nix/store/90vmpr41dzsx350k5argycaf693hnl1l-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6rfmdp9gixf5ia52yda2hf1ip71b8d6i-poppler-utils-0.67.0/lib  /nix/store/6rfmdp9gixf5ia52yda2hf1ip71b8d6i-poppler-utils-0.67.0/bin
patching script interpreter paths in /nix/store/6rfmdp9gixf5ia52yda2hf1ip71b8d6i-poppler-utils-0.67.0
checking for references to /build in /nix/store/6rfmdp9gixf5ia52yda2hf1ip71b8d6i-poppler-utils-0.67.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/ym23aldhaz7irzpmhblwp7pcbjnbkwdk-poppler-utils-0.67.0-dev
strip is /nix/store/90vmpr41dzsx350k5argycaf693hnl1l-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ym23aldhaz7irzpmhblwp7pcbjnbkwdk-poppler-utils-0.67.0-dev/lib
patching script interpreter paths in /nix/store/ym23aldhaz7irzpmhblwp7pcbjnbkwdk-poppler-utils-0.67.0-dev
checking for references to /build in /nix/store/ym23aldhaz7irzpmhblwp7pcbjnbkwdk-poppler-utils-0.67.0-dev...
/nix/store/6rfmdp9gixf5ia52yda2hf1ip71b8d6i-poppler-utils-0.67.0
```
