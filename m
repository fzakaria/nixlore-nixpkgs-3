From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] (17.09) browserpass: 2.0.11 -> 2.0.13
Date: Wed, 21 Mar 2018 15:50:13 +0000
Message-ID: <37503.c374988249@nixpkgs.nixlore.dev>
In-Reply-To: <37503@nixpkgs.nixlore.dev>
References: <37503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37503#issuecomment-374988249
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37503&attempt_id=e0b70580-e0d4-44f3-b034-7bbe2c6f1161)

Attempted: browserpass

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/1rlzhm4jbqjawc1r8wma35yqk1f0isg9-browserpass-2.0.13-bin
shrinking /nix/store/1rlzhm4jbqjawc1r8wma35yqk1f0isg9-browserpass-2.0.13-bin/bin/browserpass
stripping (with flags -S) in /nix/store/1rlzhm4jbqjawc1r8wma35yqk1f0isg9-browserpass-2.0.13-bin/lib  /nix/store/1rlzhm4jbqjawc1r8wma35yqk1f0isg9-browserpass-2.0.13-bin/bin
patching script interpreter paths in /nix/store/1rlzhm4jbqjawc1r8wma35yqk1f0isg9-browserpass-2.0.13-bin
checking for references to /tmp/nix-build-browserpass-2.0.13.drv-0 in /nix/store/1rlzhm4jbqjawc1r8wma35yqk1f0isg9-browserpass-2.0.13-bin...
shrinking RPATHs of ELF executables and libraries in /nix/store/ic25mylga1njgdbq27pmka7z28rnppm8-browserpass-2.0.13
patching script interpreter paths in /nix/store/ic25mylga1njgdbq27pmka7z28rnppm8-browserpass-2.0.13
/nix/store/ic25mylga1njgdbq27pmka7z28rnppm8-browserpass-2.0.13/share/go/src/github.com/dannyvankooten/browserpass/install.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/jgw8hxx7wzkyhb2dr9hwsd9h2caaasdc-bash-4.4-p12/bin/bash"
checking for references to /tmp/nix-build-browserpass-2.0.13.drv-0 in /nix/store/ic25mylga1njgdbq27pmka7z28rnppm8-browserpass-2.0.13...
```
