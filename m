From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: set mysql socket path if mysql[i] or pdo_mysql support is enabled
Date: Sun, 23 Sep 2018 13:43:28 +0000
Message-ID: <47220.c423817514@nixpkgs.nixlore.dev>
In-Reply-To: <47220@nixpkgs.nixlore.dev>
References: <47220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47220#issuecomment-423817514
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47220&attempt_id=0cba38ba-1ea6-4ba8-bc25-0d29cc998d54)

Attempted: php

Partial log (click to expand)
```
/nix/store/mjdnccg698i42hxv792ibix2nccx1q0m-php-7.2.8/bin/peardev: interpreter directive changed from "/bin/sh" to "/nix/store/z2pc6bbx9d1mwwahnds31a7nlvjbi9zr-bash-4.4-p23/bin/sh"
/nix/store/mjdnccg698i42hxv792ibix2nccx1q0m-php-7.2.8/bin/pecl: interpreter directive changed from "/bin/sh" to "/nix/store/z2pc6bbx9d1mwwahnds31a7nlvjbi9zr-bash-4.4-p23/bin/sh"
/nix/store/mjdnccg698i42hxv792ibix2nccx1q0m-php-7.2.8/bin/php-config: interpreter directive changed from " /bin/sh" to "/nix/store/z2pc6bbx9d1mwwahnds31a7nlvjbi9zr-bash-4.4-p23/bin/sh"
/nix/store/mjdnccg698i42hxv792ibix2nccx1q0m-php-7.2.8/lib/build/shtool: interpreter directive changed from "/bin/sh" to "/nix/store/z2pc6bbx9d1mwwahnds31a7nlvjbi9zr-bash-4.4-p23/bin/sh"
/nix/store/mjdnccg698i42hxv792ibix2nccx1q0m-php-7.2.8/lib/build/config.guess: interpreter directive changed from " /bin/sh" to "/nix/store/z2pc6bbx9d1mwwahnds31a7nlvjbi9zr-bash-4.4-p23/bin/sh"
/nix/store/mjdnccg698i42hxv792ibix2nccx1q0m-php-7.2.8/lib/build/config.sub: interpreter directive changed from " /bin/sh" to "/nix/store/z2pc6bbx9d1mwwahnds31a7nlvjbi9zr-bash-4.4-p23/bin/sh"
moving /nix/store/mjdnccg698i42hxv792ibix2nccx1q0m-php-7.2.8/sbin/* to /nix/store/mjdnccg698i42hxv792ibix2nccx1q0m-php-7.2.8/bin
strip is /nix/store/4w56qihlrddav67p7d1vy5qkyayaqw11-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/75hgyjpskygn2ch87z5qvnvnvqln9ws3-php-7.2.8-dev
/nix/store/mjdnccg698i42hxv792ibix2nccx1q0m-php-7.2.8
```
