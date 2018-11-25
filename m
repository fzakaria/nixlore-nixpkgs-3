From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] semver-tool: init at 2.1.0
Date: Sun, 25 Nov 2018 01:03:40 +0000
Message-ID: <51004.c441407382@nixpkgs.nixlore.dev>
In-Reply-To: <51004@nixpkgs.nixlore.dev>
References: <51004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51004#issuecomment-441407382
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51004&attempt_id=259138ac-0b5e-4015-b55a-a89b8a2b4ed2)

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
builder for '/nix/store/fwc61xpzp8f56is3pnzdlacc2s5a5xaw-semver-tool-2.1.0.drv' failed with exit code 2
error: build of '/nix/store/fwc61xpzp8f56is3pnzdlacc2s5a5xaw-semver-tool-2.1.0.drv' failed
```
