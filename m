From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: 7.2.6 -> 7.2.7
Date: Sat, 23 Jun 2018 21:23:00 +0000
Message-ID: <42461.c399711474@nixpkgs.nixlore.dev>
In-Reply-To: <42461@nixpkgs.nixlore.dev>
References: <42461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42461#issuecomment-399711474
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42461&attempt_id=99268f98-5984-40af-8978-96e15bda2418)

Attempted: php

Partial log (click to expand)
```
/nix/store/s94w7mjw1hmb0rc74qgkbzb44fjjm6p8-php-7.2.7/bin/pear: interpreter directive changed from "/bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
/nix/store/s94w7mjw1hmb0rc74qgkbzb44fjjm6p8-php-7.2.7/bin/php-config: interpreter directive changed from " /bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
/nix/store/s94w7mjw1hmb0rc74qgkbzb44fjjm6p8-php-7.2.7/bin/phpize: interpreter directive changed from "/bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/s94w7mjw1hmb0rc74qgkbzb44fjjm6p8-php-7.2.7...
moving /nix/store/s94w7mjw1hmb0rc74qgkbzb44fjjm6p8-php-7.2.7/sbin/* to /nix/store/s94w7mjw1hmb0rc74qgkbzb44fjjm6p8-php-7.2.7/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/6aq1hlx00vxicda1mirdm0si6rxd4zm7-php-7.2.7-dev
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/6aq1hlx00vxicda1mirdm0si6rxd4zm7-php-7.2.7-dev
checking for references to /build in /nix/store/6aq1hlx00vxicda1mirdm0si6rxd4zm7-php-7.2.7-dev...
/nix/store/s94w7mjw1hmb0rc74qgkbzb44fjjm6p8-php-7.2.7
```
