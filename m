From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wire-desktop: don't explicitly set phases
Date: Sun, 11 Nov 2018 03:17:59 +0000
Message-ID: <50219.c437640299@nixpkgs.nixlore.dev>
In-Reply-To: <50219@nixpkgs.nixlore.dev>
References: <50219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50219#issuecomment-437640299
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50219&attempt_id=06c05150-26a7-4135-a188-f6e118d1e0c3)

Attempted: wire-desktop

Partial log (click to expand)
```
no configure script, doing nothing
installing
post-installation fixup
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2nrrf87i11cjy6fvg4yiqfi7nkh7zk09-wire-desktop-3.3.2872/bin
patching script interpreter paths in /nix/store/2nrrf87i11cjy6fvg4yiqfi7nkh7zk09-wire-desktop-3.3.2872
/nix/store/2nrrf87i11cjy6fvg4yiqfi7nkh7zk09-wire-desktop-3.3.2872/opt/Wire/resources/app/node_modules/ajv/scripts/prepare-tests: interpreter directive changed from "/usr/bin/env sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/2nrrf87i11cjy6fvg4yiqfi7nkh7zk09-wire-desktop-3.3.2872/opt/Wire/resources/app/node_modules/ajv/scripts/travis-gh-pages: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/2nrrf87i11cjy6fvg4yiqfi7nkh7zk09-wire-desktop-3.3.2872...
/nix/store/2nrrf87i11cjy6fvg4yiqfi7nkh7zk09-wire-desktop-3.3.2872
```
