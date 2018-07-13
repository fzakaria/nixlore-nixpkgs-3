From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] circleci-cli: init at 2018-05-12
Date: Fri, 13 Jul 2018 07:23:26 +0000
Message-ID: <43432.c404749477@nixpkgs.nixlore.dev>
In-Reply-To: <43432@nixpkgs.nixlore.dev>
References: <43432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43432#issuecomment-404749477
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43432&attempt_id=e18c6dc7-94c8-4efc-beb6-e44caac52131)

Attempted: circleci-cli

Partial log (click to expand)
```
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/mf113ssqhfs7pwb0xb8b9rs7lqw1s8wb-circleci-cli-2018-05-12
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/mf113ssqhfs7pwb0xb8b9rs7lqw1s8wb-circleci-cli-2018-05-12/bin
patching script interpreter paths in /nix/store/mf113ssqhfs7pwb0xb8b9rs7lqw1s8wb-circleci-cli-2018-05-12
/nix/store/mf113ssqhfs7pwb0xb8b9rs7lqw1s8wb-circleci-cli-2018-05-12/bin/circleci: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/mf113ssqhfs7pwb0xb8b9rs7lqw1s8wb-circleci-cli-2018-05-12...
/nix/store/mf113ssqhfs7pwb0xb8b9rs7lqw1s8wb-circleci-cli-2018-05-12
```
