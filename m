From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] extract_url: init at 1.6.2
Date: Sat, 25 Aug 2018 14:12:10 +0000
Message-ID: <45624.c415971967@nixpkgs.nixlore.dev>
In-Reply-To: <45624@nixpkgs.nixlore.dev>
References: <45624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45624#issuecomment-415971967
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45624&attempt_id=95acf8f3-a685-4ae3-84eb-aea7e6465e0e)

Attempted: extract_url

Partial log (click to expand)
```
install flags: SHELL=/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/bash prefix=\$\(out\) install
/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/bash: ./extract_url.pl: /usr/bin/env: bad interpreter: No such file or directory
perl -cw extract_url.pl
extract_url.pl syntax OK
# target: install-bin - Install programs
/usr/bin/install -m 755 -d /nix/store/palsb9a8l3yhz1n1bamwv46gy6pw7akh-extract_url-1.6.2/bin
/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/bash: /usr/bin/install: No such file or directory
make: *** [Makefile:149: install-bin] Error 127
builder for '/nix/store/qb95smp18fjpbl43jjmn8g4ch1nkbdlr-extract_url-1.6.2.drv' failed with exit code 2
error: build of '/nix/store/qb95smp18fjpbl43jjmn8g4ch1nkbdlr-extract_url-1.6.2.drv' failed
```
