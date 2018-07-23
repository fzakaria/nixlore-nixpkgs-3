From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: tidySupport option
Date: Mon, 23 Jul 2018 15:42:08 +0000
Message-ID: <31849.c407103357@nixpkgs.nixlore.dev>
In-Reply-To: <31849@nixpkgs.nixlore.dev>
References: <31849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31849#issuecomment-407103357
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.31849&attempt_id=9a16448b-6915-431a-a2cc-036e6fa5c6a6)

Attempted: php

Partial log (click to expand)
```
/nix/store/93yxka58l369rw2h1fik7ybk2dg4dqva-php-7.2.7/lib/build/config.guess: interpreter directive changed from " /bin/sh" to "/nix/store/8i8hqj3hg3axirbp7f990s1x50mnmq73-bash-4.4-p23/bin/sh"
/nix/store/93yxka58l369rw2h1fik7ybk2dg4dqva-php-7.2.7/lib/build/shtool: interpreter directive changed from "/bin/sh" to "/nix/store/8i8hqj3hg3axirbp7f990s1x50mnmq73-bash-4.4-p23/bin/sh"
/nix/store/93yxka58l369rw2h1fik7ybk2dg4dqva-php-7.2.7/lib/build/config.sub: interpreter directive changed from " /bin/sh" to "/nix/store/8i8hqj3hg3axirbp7f990s1x50mnmq73-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/93yxka58l369rw2h1fik7ybk2dg4dqva-php-7.2.7...
moving /nix/store/93yxka58l369rw2h1fik7ybk2dg4dqva-php-7.2.7/sbin/* to /nix/store/93yxka58l369rw2h1fik7ybk2dg4dqva-php-7.2.7/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/dbglkjbwnxvfji6zp5f1d73qp71jiw9v-php-7.2.7-dev
strip is /nix/store/fzsyclvxz1p2ia83caniy93v8cwarg0j-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/dbglkjbwnxvfji6zp5f1d73qp71jiw9v-php-7.2.7-dev
checking for references to /build in /nix/store/dbglkjbwnxvfji6zp5f1d73qp71jiw9v-php-7.2.7-dev...
/nix/store/93yxka58l369rw2h1fik7ybk2dg4dqva-php-7.2.7
```
