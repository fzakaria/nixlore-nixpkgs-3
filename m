From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pypi2nix: update to current git master
Date: Thu, 15 Mar 2018 18:44:05 +0000
Message-ID: <37135.c373482733@nixpkgs.nixlore.dev>
In-Reply-To: <37135@nixpkgs.nixlore.dev>
References: <37135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37135#issuecomment-373482733
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37135&attempt_id=000340a0-6026-4e54-ade8-23fde99a4304)

Attempted: pypi2nix

Partial log (click to expand)
```
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/swljrzfim1n74djiqgi3a9h9kfbc32al-pypi2nix-654c36cdb69572837cc242840e71361c156fd08d
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/swljrzfim1n74djiqgi3a9h9kfbc32al-pypi2nix-654c36cdb69572837cc242840e71361c156fd08d/bin
patching script interpreter paths in /nix/store/swljrzfim1n74djiqgi3a9h9kfbc32al-pypi2nix-654c36cdb69572837cc242840e71361c156fd08d
/nix/store/swljrzfim1n74djiqgi3a9h9kfbc32al-pypi2nix-654c36cdb69572837cc242840e71361c156fd08d/pkgs/requests/packages/chardet/chardetect.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/p1bp0kpmxi7nzrla7n7c4waqic0a2myk-python3-3.6.4/bin/python"
checking for references to /build in /nix/store/swljrzfim1n74djiqgi3a9h9kfbc32al-pypi2nix-654c36cdb69572837cc242840e71361c156fd08d...
/nix/store/swljrzfim1n74djiqgi3a9h9kfbc32al-pypi2nix-654c36cdb69572837cc242840e71361c156fd08d
```
