From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] leocad: 17.02 -> 17.07
Date: Sat, 30 Dec 2017 00:47:58 +0000
Message-ID: <33193.r86021223@nixpkgs.nixlore.dev>
In-Reply-To: <33193@nixpkgs.nixlore.dev>
References: <33193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33193#pullrequestreview-86021223
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: x86_64-darwin

```
source root is source
patching sources
configuring
sh: g++: command not found
qmake4Hook: enabled parallel building
building
build flags: -j1 -l1 SHELL=/nix/store/hiv85an0qyzj6ps88f5pvkbbdj8238nj-bash-4.4-p12/bin/bash
make: *** No rule to make target '/private/tmp/nix-build-leocad-17.07.drv-0/source/library.bin', needed by 'build/release/LeoCAD.app/Contents/Resources/library.bin'.  Stop.
builder for ‘/nix/store/lpcpvpl5h9bfsamn4lbw2i7p7fwsh1xy-leocad-17.07.drv’ failed with exit code 2
error: build of ‘/nix/store/lpcpvpl5h9bfsamn4lbw2i7p7fwsh1xy-leocad-17.07.drv’ failed
```
