From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] musl: apply other selected upstream fixes while rebuilding
Date: Tue, 18 Sep 2018 23:06:05 +0000
Message-ID: <46871.c422587824@nixpkgs.nixlore.dev>
In-Reply-To: <46871@nixpkgs.nixlore.dev>
References: <46871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46871#issuecomment-422587824
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46871&attempt_id=1967adf9-51ba-4cf5-b69b-d033315abb60)

Attempted: musl

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/s4y9bss9qra3s6dgcxf70xjjzq15r995-musl-1.1.20-dev
patching script interpreter paths in /nix/store/s4y9bss9qra3s6dgcxf70xjjzq15r995-musl-1.1.20-dev
/nix/store/s4y9bss9qra3s6dgcxf70xjjzq15r995-musl-1.1.20-dev/bin/ld.musl-clang: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/s4y9bss9qra3s6dgcxf70xjjzq15r995-musl-1.1.20-dev/bin/musl-clang: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/s4y9bss9qra3s6dgcxf70xjjzq15r995-musl-1.1.20-dev/bin/musl-gcc: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/s4y9bss9qra3s6dgcxf70xjjzq15r995-musl-1.1.20-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/iffydym522azv7iajrhardp23lq3ffdr-musl-1.1.20-debug
patching script interpreter paths in /nix/store/iffydym522azv7iajrhardp23lq3ffdr-musl-1.1.20-debug
checking for references to /build in /nix/store/iffydym522azv7iajrhardp23lq3ffdr-musl-1.1.20-debug...
/nix/store/rmj74cfjzj3xicrz8rwrw6giq8fy3mgq-musl-1.1.20
```
