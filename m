From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: tidySupport option
Date: Mon, 23 Jul 2018 15:44:14 +0000
Message-ID: <31849.c407104050@nixpkgs.nixlore.dev>
In-Reply-To: <31849@nixpkgs.nixlore.dev>
References: <31849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31849#issuecomment-407104050
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.31849&attempt_id=1ce5f8b2-09e5-4453-9237-d53003a9f741)

Attempted: php

Partial log (click to expand)
```
/nix/store/2ixijnda7dyr7dkdk432z3mclywsnjs5-php-7.2.7/bin/pear: interpreter directive changed from "/bin/sh" to "/nix/store/xlv8nwq2cbxm2yancb3yk3424ziyb91q-bash-4.4-p23/bin/sh"
/nix/store/2ixijnda7dyr7dkdk432z3mclywsnjs5-php-7.2.7/bin/php-config: interpreter directive changed from " /bin/sh" to "/nix/store/xlv8nwq2cbxm2yancb3yk3424ziyb91q-bash-4.4-p23/bin/sh"
/nix/store/2ixijnda7dyr7dkdk432z3mclywsnjs5-php-7.2.7/bin/phpize: interpreter directive changed from "/bin/sh" to "/nix/store/xlv8nwq2cbxm2yancb3yk3424ziyb91q-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/2ixijnda7dyr7dkdk432z3mclywsnjs5-php-7.2.7...
moving /nix/store/2ixijnda7dyr7dkdk432z3mclywsnjs5-php-7.2.7/sbin/* to /nix/store/2ixijnda7dyr7dkdk432z3mclywsnjs5-php-7.2.7/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/nis9vb9qj1ygrs9ibf0fll16qk6bna7g-php-7.2.7-dev
strip is /nix/store/h0nc84ybvb8g724fwysvcghh1675wjli-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/nis9vb9qj1ygrs9ibf0fll16qk6bna7g-php-7.2.7-dev
checking for references to /build in /nix/store/nis9vb9qj1ygrs9ibf0fll16qk6bna7g-php-7.2.7-dev...
/nix/store/2ixijnda7dyr7dkdk432z3mclywsnjs5-php-7.2.7
```
