From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] semver-tool: init at 2.1.0
Date: Sun, 25 Nov 2018 01:03:50 +0000
Message-ID: <51004.c441407389@nixpkgs.nixlore.dev>
In-Reply-To: <51004@nixpkgs.nixlore.dev>
References: <51004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51004#issuecomment-441407389
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51004&attempt_id=7e2a0726-2fad-4597-895d-fcab0da45421)

Attempted: semver-tool

Partial log (click to expand)
```
updateAutotoolsGnuConfigScriptsPhase
configuring
no configure script, doing nothing
building
build flags: SHELL=/nix/store/n1kfdl37qpzh3xn6klbym1ay6xpxvmw1-bash-4.4-p23/bin/bash
test/documentation-test
/nix/store/n1kfdl37qpzh3xn6klbym1ay6xpxvmw1-bash-4.4-p23/bin/bash: test/documentation-test: /usr/bin/env: bad interpreter: No such file or directory
make: *** [Makefile:4: test] Error 126
builder for '/nix/store/xyl1w8v5wsh72xxi36r4a4klxzp9kkfw-semver-tool-2.1.0.drv' failed with exit code 2
error: build of '/nix/store/xyl1w8v5wsh72xxi36r4a4klxzp9kkfw-semver-tool-2.1.0.drv' failed
```
