From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exim: add optional support for PAM
Date: Mon, 17 Sep 2018 08:44:38 +0000
Message-ID: <46744.c421930479@nixpkgs.nixlore.dev>
In-Reply-To: <46744@nixpkgs.nixlore.dev>
References: <46744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46744#issuecomment-421930479
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46744&attempt_id=a226257a-bb42-4512-827c-b523794aa230)

Attempted: exim

Partial log (click to expand)
```
gzipping man pages under /nix/store/2kkpdf074045lz1w6msy8q3fdqxjfg3h-exim-4.91/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2kkpdf074045lz1w6msy8q3fdqxjfg3h-exim-4.91/bin
patching script interpreter paths in /nix/store/2kkpdf074045lz1w6msy8q3fdqxjfg3h-exim-4.91
/nix/store/2kkpdf074045lz1w6msy8q3fdqxjfg3h-exim-4.91/bin/exiwhat: interpreter directive changed from " /bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/2kkpdf074045lz1w6msy8q3fdqxjfg3h-exim-4.91/bin/exinext: interpreter directive changed from " /bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/2kkpdf074045lz1w6msy8q3fdqxjfg3h-exim-4.91/bin/exim_checkaccess: interpreter directive changed from " /bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/2kkpdf074045lz1w6msy8q3fdqxjfg3h-exim-4.91/bin/exicyclog: interpreter directive changed from " /bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/2kkpdf074045lz1w6msy8q3fdqxjfg3h-exim-4.91...
/nix/store/2kkpdf074045lz1w6msy8q3fdqxjfg3h-exim-4.91
```
