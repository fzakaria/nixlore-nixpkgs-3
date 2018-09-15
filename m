From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] php: 7.2.8 -> 7.2.10, 7.1.21 -> 7.1.22
Date: Sat, 15 Sep 2018 12:31:39 +0000
Message-ID: <46694.c421562844@nixpkgs.nixlore.dev>
In-Reply-To: <46694@nixpkgs.nixlore.dev>
References: <46694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46694#issuecomment-421562844
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46694&attempt_id=19b3c297-4b15-4478-a873-3275fad3b100)

Attempted: php

Partial log (click to expand)
```
/nix/store/ax4ld5rmnagcff08srgxbjpsb75vsmf4-php-7.2.10/lib/build/config.guess: interpreter directive changed from " /bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/ax4ld5rmnagcff08srgxbjpsb75vsmf4-php-7.2.10/lib/build/shtool: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/ax4ld5rmnagcff08srgxbjpsb75vsmf4-php-7.2.10/lib/build/config.sub: interpreter directive changed from " /bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/ax4ld5rmnagcff08srgxbjpsb75vsmf4-php-7.2.10...
moving /nix/store/ax4ld5rmnagcff08srgxbjpsb75vsmf4-php-7.2.10/sbin/* to /nix/store/ax4ld5rmnagcff08srgxbjpsb75vsmf4-php-7.2.10/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/pbv2l8bi0p1ag97nj7g00npypf909pvj-php-7.2.10-dev
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/pbv2l8bi0p1ag97nj7g00npypf909pvj-php-7.2.10-dev
checking for references to /build in /nix/store/pbv2l8bi0p1ag97nj7g00npypf909pvj-php-7.2.10-dev...
/nix/store/ax4ld5rmnagcff08srgxbjpsb75vsmf4-php-7.2.10
```
