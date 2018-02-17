From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reflex: init at 0.2.0
Date: Sat, 17 Feb 2018 00:06:04 +0000
Message-ID: <35053.c366393984@nixpkgs.nixlore.dev>
In-Reply-To: <35053@nixpkgs.nixlore.dev>
References: <35053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35053#issuecomment-366393984
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35053&attempt_id=bc7c7ac9-e223-4ab0-b7ba-2de43ed99925)

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/lrrw61112ci184vfj97pyhvk1sy783xx-reflex-0.2.0-bin
checking for references to /build in /nix/store/lrrw61112ci184vfj97pyhvk1sy783xx-reflex-0.2.0-bin...
shrinking RPATHs of ELF executables and libraries in /nix/store/jg47c8yapi0i1rbkr7dk9pmipk1g8s8x-reflex-0.2.0
strip is /nix/store/adidfx4pa7vmvby0gjqqmiwg2x49yr27-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/jg47c8yapi0i1rbkr7dk9pmipk1g8s8x-reflex-0.2.0
/nix/store/jg47c8yapi0i1rbkr7dk9pmipk1g8s8x-reflex-0.2.0/share/go/src/github.com/cespare/reflex/vendor/github.com/kr/pty/mktypes.bash: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/fcxliihmhm2ak9z4890gk0qw63zsbrcx-bash-4.4-p12/bin/bash"
/nix/store/jg47c8yapi0i1rbkr7dk9pmipk1g8s8x-reflex-0.2.0/share/go/src/github.com/cespare/reflex/vendor/golang.org/x/sys/unix/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/fcxliihmhm2ak9z4890gk0qw63zsbrcx-bash-4.4-p12/bin/bash"
/nix/store/jg47c8yapi0i1rbkr7dk9pmipk1g8s8x-reflex-0.2.0/share/go/src/github.com/cespare/reflex/vendor/golang.org/x/sys/unix/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/fcxliihmhm2ak9z4890gk0qw63zsbrcx-bash-4.4-p12/bin/bash"
checking for references to /build in /nix/store/jg47c8yapi0i1rbkr7dk9pmipk1g8s8x-reflex-0.2.0...
/nix/store/lrrw61112ci184vfj97pyhvk1sy783xx-reflex-0.2.0-bin
```
