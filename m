From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prettyping: init 1.0.1
Date: Wed, 05 Sep 2018 05:49:44 +0000
Message-ID: <46008.c418607217@nixpkgs.nixlore.dev>
In-Reply-To: <46008@nixpkgs.nixlore.dev>
References: <46008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46008#issuecomment-418607217
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46008&attempt_id=eaff97a4-2e7e-4f72-83b4-0e67a504d8c4)

Attempted: prettyping

Partial log (click to expand)
```
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/pfhnr8hhd0w3fwkyldg3sp7vahc6vqbc-prettyping-1.0.1
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/pfhnr8hhd0w3fwkyldg3sp7vahc6vqbc-prettyping-1.0.1/bin
patching script interpreter paths in /nix/store/pfhnr8hhd0w3fwkyldg3sp7vahc6vqbc-prettyping-1.0.1
/nix/store/pfhnr8hhd0w3fwkyldg3sp7vahc6vqbc-prettyping-1.0.1/bin/prettyping: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/pfhnr8hhd0w3fwkyldg3sp7vahc6vqbc-prettyping-1.0.1...
/nix/store/pfhnr8hhd0w3fwkyldg3sp7vahc6vqbc-prettyping-1.0.1
```
