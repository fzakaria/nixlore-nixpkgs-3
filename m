From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: set mysql socket path if mysql[i] or pdo_mysql support is enabled
Date: Sun, 23 Sep 2018 16:06:47 +0000
Message-ID: <47227.c423827182@nixpkgs.nixlore.dev>
In-Reply-To: <47227@nixpkgs.nixlore.dev>
References: <47227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47227#issuecomment-423827182
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47227&attempt_id=88c92c94-da6c-4a31-bd87-5923f0b03f5c)

Attempted: php

Partial log (click to expand)
```
/nix/store/lqc4lp6ivh7pp9dk5pjfj4maxzkpi3as-php-7.2.8/lib/build/config.guess: interpreter directive changed from " /bin/sh" to "/nix/store/lw7xaqhakk0i1c631m3cvac3x4lc5gr5-bash-4.4-p12/bin/sh"
/nix/store/lqc4lp6ivh7pp9dk5pjfj4maxzkpi3as-php-7.2.8/lib/build/shtool: interpreter directive changed from "/bin/sh" to "/nix/store/lw7xaqhakk0i1c631m3cvac3x4lc5gr5-bash-4.4-p12/bin/sh"
/nix/store/lqc4lp6ivh7pp9dk5pjfj4maxzkpi3as-php-7.2.8/lib/build/config.sub: interpreter directive changed from " /bin/sh" to "/nix/store/lw7xaqhakk0i1c631m3cvac3x4lc5gr5-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/lqc4lp6ivh7pp9dk5pjfj4maxzkpi3as-php-7.2.8...
moving /nix/store/lqc4lp6ivh7pp9dk5pjfj4maxzkpi3as-php-7.2.8/sbin/* to /nix/store/lqc4lp6ivh7pp9dk5pjfj4maxzkpi3as-php-7.2.8/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/ilm8nz0hwydyv9p93abkcz9rrgnn8hh8-php-7.2.8-dev
strip is /nix/store/k8b9hqv58dd1z0j4ikak24ykndcm91s6-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/ilm8nz0hwydyv9p93abkcz9rrgnn8hh8-php-7.2.8-dev
checking for references to /build in /nix/store/ilm8nz0hwydyv9p93abkcz9rrgnn8hh8-php-7.2.8-dev...
/nix/store/lqc4lp6ivh7pp9dk5pjfj4maxzkpi3as-php-7.2.8
```
