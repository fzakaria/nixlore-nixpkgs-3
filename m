From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] v8_6_x: 6.2.414.27 -> 6.6.335
Date: Mon, 19 Mar 2018 00:10:23 +0000
Message-ID: <37344.c374069473@nixpkgs.nixlore.dev>
In-Reply-To: <37344@nixpkgs.nixlore.dev>
References: <37344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37344#issuecomment-374069473
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37344&attempt_id=4649cd88-12cc-4081-9eb4-f865b7699ab3)

Attempted: v8_6_x

Partial log (click to expand)
```
unpacking source archive /nix/store/21p5shdw1a8jh9haykpwvnlba4jwjr1l-source
source root is source
patching sources
patching script interpreter paths in tools/dev/v8gen.py
tools/dev/v8gen.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/7phlwa2vs0vlxr2w9gvyr3bhl2a032ii-python-2.7.14/bin/python"
updateAutotoolsGnuConfigScriptsPhase
Updating Autotools / GNU config script to a newer upstream version: ./third_party/icu/source/config.sub
cp: cannot remove './third_party/icu/source/config.sub': Permission denied
builder for '/nix/store/vxnw0jb5xdpv0brm2c6a92qjl1ncglc8-v8-6.6.335.drv' failed with exit code 1
[31;1merror:[0m build of '/nix/store/vxnw0jb5xdpv0brm2c6a92qjl1ncglc8-v8-6.6.335.drv' failed
```
