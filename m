From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] circleci-cli: init at 2018-05-12
Date: Fri, 13 Jul 2018 07:23:19 +0000
Message-ID: <43432.c404749460@nixpkgs.nixlore.dev>
In-Reply-To: <43432@nixpkgs.nixlore.dev>
References: <43432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43432#issuecomment-404749460
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43432&attempt_id=c0e3ba15-40f7-4c7e-9594-8c4dd7907b7f)

Attempted: circleci-cli

Partial log (click to expand)
```
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/r2acc2rbnb1mnjwkq5sipw167q3cl3xm-circleci-cli-2018-05-12
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/r2acc2rbnb1mnjwkq5sipw167q3cl3xm-circleci-cli-2018-05-12/bin
patching script interpreter paths in /nix/store/r2acc2rbnb1mnjwkq5sipw167q3cl3xm-circleci-cli-2018-05-12
/nix/store/r2acc2rbnb1mnjwkq5sipw167q3cl3xm-circleci-cli-2018-05-12/bin/circleci: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/r2acc2rbnb1mnjwkq5sipw167q3cl3xm-circleci-cli-2018-05-12...
/nix/store/r2acc2rbnb1mnjwkq5sipw167q3cl3xm-circleci-cli-2018-05-12
```
