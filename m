From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clipmenu: 5.4.0 -> 5.5.0
Date: Fri, 24 Aug 2018 19:39:22 +0000
Message-ID: <45604.c415862145@nixpkgs.nixlore.dev>
In-Reply-To: <45604@nixpkgs.nixlore.dev>
References: <45604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45604#issuecomment-415862145
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45604&attempt_id=6e581545-37d7-4866-b7dd-6156601a2003)

Attempted: clipmenu

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/b89inncqhakilbm44gavprvl2y5lkjdn-clipmenu-5.5.0
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/b89inncqhakilbm44gavprvl2y5lkjdn-clipmenu-5.5.0/bin
patching script interpreter paths in /nix/store/b89inncqhakilbm44gavprvl2y5lkjdn-clipmenu-5.5.0
/nix/store/b89inncqhakilbm44gavprvl2y5lkjdn-clipmenu-5.5.0/bin/.clipmenud-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/bash"
/nix/store/b89inncqhakilbm44gavprvl2y5lkjdn-clipmenu-5.5.0/bin/.clipmenu-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/bash"
/nix/store/b89inncqhakilbm44gavprvl2y5lkjdn-clipmenu-5.5.0/bin/.clipdel-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/b89inncqhakilbm44gavprvl2y5lkjdn-clipmenu-5.5.0...
/nix/store/b89inncqhakilbm44gavprvl2y5lkjdn-clipmenu-5.5.0
```
