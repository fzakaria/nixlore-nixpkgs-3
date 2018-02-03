From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doom-bcc-git: init at 2018.01.04
Date: Sat, 03 Feb 2018 23:44:07 +0000
Message-ID: <34572.c362866600@nixpkgs.nixlore.dev>
In-Reply-To: <34572@nixpkgs.nixlore.dev>
References: <34572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34572#issuecomment-362866600
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34572&attempt_id=7ea177b5-dde5-411a-8a2b-b16382e34497)

Partial log (click to expand)
```
build flags: -j4 -l4 SHELL=/nix/store/s8mff1kmnc63b21ybdid2ni0fw7mzy7r-bash-4.4-p12/bin/bash
gcc -c -Wall -Wno-unused -std=c99 -pedantic -Wstrict-aliasing -Wstrict-aliasing=2 -Wmissing-field-initializers -D_BSD_SOURCE -D_DEFAULT_SOURCE -Isrc -I src/parse -o build/builtin.o src/builtin.c
gcc -c -Wall -Wno-unused -std=c99 -pedantic -Wstrict-aliasing -Wstrict-aliasing=2 -Wmissing-field-initializers -D_BSD_SOURCE -D_DEFAULT_SOURCE -Isrc -I src/parse -o build/common.o src/common.c
/nix/store/s8mff1kmnc63b21ybdid2ni0fw7mzy7r-bash-4.4-p12/bin/bash: gcc: command not found
make: *** [Makefile:86: build/builtin.o] Error 127
make: *** Waiting for unfinished jobs....
/nix/store/s8mff1kmnc63b21ybdid2ni0fw7mzy7r-bash-4.4-p12/bin/bash: gcc: command not found
make: *** [Makefile:92: build/common.o] Error 127
builder for '/nix/store/ai28pgwasznw764xddx1zl15f9pa2bbq-doom-bcc-git-0.8.0.2018.01.04.drv' failed with exit code 2
error: build of '/nix/store/ai28pgwasznw764xddx1zl15f9pa2bbq-doom-bcc-git-0.8.0.2018.01.04.drv' failed
```
