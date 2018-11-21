From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lego: 1.0.1 -> 1.2.1
Date: Wed, 21 Nov 2018 12:13:43 +0000
Message-ID: <50767.c440642021@nixpkgs.nixlore.dev>
In-Reply-To: <50767@nixpkgs.nixlore.dev>
References: <50767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50767#issuecomment-440642021
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50767&attempt_id=a9cd9c7d-75f2-40ca-a357-d107778009d9)

Attempted: lego

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/hmhp7m6grw3k6qslfq9hcbfqyykhxh4k-lego-1.2.1-bin
shrinking /nix/store/hmhp7m6grw3k6qslfq9hcbfqyykhxh4k-lego-1.2.1-bin/bin/lego
strip is /nix/store/6dpnd5aniypn8124mmy8f88s4mq2zl07-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hmhp7m6grw3k6qslfq9hcbfqyykhxh4k-lego-1.2.1-bin/bin
patching script interpreter paths in /nix/store/hmhp7m6grw3k6qslfq9hcbfqyykhxh4k-lego-1.2.1-bin
checking for references to /build in /nix/store/hmhp7m6grw3k6qslfq9hcbfqyykhxh4k-lego-1.2.1-bin...
strip is /nix/store/6dpnd5aniypn8124mmy8f88s4mq2zl07-binutils-2.30/bin/strip
/nix/store/hmhp7m6grw3k6qslfq9hcbfqyykhxh4k-lego-1.2.1-bin
```
