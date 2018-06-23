From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: 7.2.6 -> 7.2.7
Date: Sat, 23 Jun 2018 21:11:09 +0000
Message-ID: <42461.c399710910@nixpkgs.nixlore.dev>
In-Reply-To: <42461@nixpkgs.nixlore.dev>
References: <42461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42461#issuecomment-399710910
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42461&attempt_id=5baf3f08-0fe5-4d17-9d2e-6ea6f09355c9)

Attempted: php

Partial log (click to expand)
```
/nix/store/n62w6pi30bkz1i08h1wr1icrabkky794-php-7.2.7/lib/build/config.guess: interpreter directive changed from " /bin/sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
/nix/store/n62w6pi30bkz1i08h1wr1icrabkky794-php-7.2.7/lib/build/shtool: interpreter directive changed from "/bin/sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
/nix/store/n62w6pi30bkz1i08h1wr1icrabkky794-php-7.2.7/lib/build/config.sub: interpreter directive changed from " /bin/sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/n62w6pi30bkz1i08h1wr1icrabkky794-php-7.2.7...
moving /nix/store/n62w6pi30bkz1i08h1wr1icrabkky794-php-7.2.7/sbin/* to /nix/store/n62w6pi30bkz1i08h1wr1icrabkky794-php-7.2.7/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/g49ajw1anzqq88smyk14xpmk42hg9ffj-php-7.2.7-dev
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/g49ajw1anzqq88smyk14xpmk42hg9ffj-php-7.2.7-dev
checking for references to /build in /nix/store/g49ajw1anzqq88smyk14xpmk42hg9ffj-php-7.2.7-dev...
/nix/store/n62w6pi30bkz1i08h1wr1icrabkky794-php-7.2.7
```
