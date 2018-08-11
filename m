From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lhapdf: fix "lhapdf list" interactive tool
Date: Sat, 11 Aug 2018 15:36:04 +0000
Message-ID: <44905.c412282723@nixpkgs.nixlore.dev>
In-Reply-To: <44905@nixpkgs.nixlore.dev>
References: <44905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44905#issuecomment-412282723
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44905&attempt_id=a7e2cae7-ebd9-4e47-ac3c-db23920923cf)

Attempted: lhapdf

Partial log (click to expand)
```
make[3]: Leaving directory '/private/tmp/nix-build-lhapdf-6.2.1.drv-0/LHAPDF-6.2.1'
make[2]: Leaving directory '/private/tmp/nix-build-lhapdf-6.2.1.drv-0/LHAPDF-6.2.1'
make[1]: Leaving directory '/private/tmp/nix-build-lhapdf-6.2.1.drv-0/LHAPDF-6.2.1'
post-installation fixup
strip is /nix/store/251fvx4mx9q4zarbca5cciasmn66p668-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/5kqzi0xbwdxq0k91qgw1n58v5aa5cnib-lhapdf-6.2.1/lib  /nix/store/5kqzi0xbwdxq0k91qgw1n58v5aa5cnib-lhapdf-6.2.1/bin
patching script interpreter paths in /nix/store/5kqzi0xbwdxq0k91qgw1n58v5aa5cnib-lhapdf-6.2.1
/nix/store/5kqzi0xbwdxq0k91qgw1n58v5aa5cnib-lhapdf-6.2.1/bin/.lhapdf-wrapped: interpreter directive changed from " /usr/bin/env python" to "/nix/store/lcb5fjx5qind424zfx8adrd3f1rn5xar-python-2.7.15/bin/python"
/nix/store/5kqzi0xbwdxq0k91qgw1n58v5aa5cnib-lhapdf-6.2.1/bin/lhapdf-config: interpreter directive changed from " /usr/bin/env bash" to "/nix/store/hp9yq2m1i066irvasv20zr2lmj54fk9h-bash-4.4-p23/bin/bash"
/nix/store/5kqzi0xbwdxq0k91qgw1n58v5aa5cnib-lhapdf-6.2.1
```
