From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] GNUs on Darwin
Date: Tue, 01 May 2018 15:16:09 +0000
Message-ID: <39790.c385696689@nixpkgs.nixlore.dev>
In-Reply-To: <39790@nixpkgs.nixlore.dev>
References: <39790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39790#issuecomment-385696689
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39790&attempt_id=cdbc335a-157d-4ca6-96f6-5e0e47270426)

Attempted: mailutils

Partial log (click to expand)
```
patching sources
applying patch /nix/store/9dvfqpgiiv9vq63lhnsw3hmb1jilc3r4-path-to-cat.patch
patching file mh/show.c
patching file mh/tests/mhparam.at
patching file mh/tests/testsuite.at
patching file testsuite/lib/mailutils.exp
applying patch /nix/store/v70k8p9lz84zvf71p4d2jnl3kq0xnym0-fix-build-mb-len-max.patch
patch: **** Only garbage was found in the patch input.
builder for '/nix/store/0yziqv82i88wgih629fm6lgi963g8h6s-mailutils-3.4.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/0yziqv82i88wgih629fm6lgi963g8h6s-mailutils-3.4.drv' failed
```
