From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] semver-tool: init at 2.1.0
Date: Sun, 25 Nov 2018 00:44:34 +0000
Message-ID: <51004.c441406670@nixpkgs.nixlore.dev>
In-Reply-To: <51004@nixpkgs.nixlore.dev>
References: <51004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51004#issuecomment-441406670
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51004&attempt_id=2a360c35-8639-4c17-b95e-8cb9bcafe342)

Attempted: semver-tool

Partial log (click to expand)
```
patching sources
configuring
no configure script, doing nothing
building
build flags: SHELL=/nix/store/n2hjbpkf4c0m48945ivxs3lmsczzw2rg-bash-4.4-p23/bin/bash
test/documentation-test
/nix/store/n2hjbpkf4c0m48945ivxs3lmsczzw2rg-bash-4.4-p23/bin/bash: test/documentation-test: /usr/bin/env: bad interpreter: No such file or directory
make: *** [Makefile:4: test] Error 126
builder for '/nix/store/yc626b3z3gg38r3jlbjba7vpw41vbd93-semver-2.1.0.drv' failed with exit code 2
error: build of '/nix/store/yc626b3z3gg38r3jlbjba7vpw41vbd93-semver-2.1.0.drv' failed
```
