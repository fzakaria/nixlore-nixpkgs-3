From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: set mysql socket path if mysql[i] or pdo_mysql support is enabled
Date: Sun, 23 Sep 2018 13:33:06 +0000
Message-ID: <47220.c423816835@nixpkgs.nixlore.dev>
In-Reply-To: <47220@nixpkgs.nixlore.dev>
References: <47220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47220#issuecomment-423816835
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47220&attempt_id=247cab2e-19e7-4c2e-8ee9-b81ff7bc7808)

Attempted: php

Partial log (click to expand)
```
/nix/store/y59cgqayvdhxy38ip46d6694jz7ags4l-php-7.2.10/lib/build/config.guess: interpreter directive changed from " /bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/y59cgqayvdhxy38ip46d6694jz7ags4l-php-7.2.10/lib/build/shtool: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/y59cgqayvdhxy38ip46d6694jz7ags4l-php-7.2.10/lib/build/config.sub: interpreter directive changed from " /bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/y59cgqayvdhxy38ip46d6694jz7ags4l-php-7.2.10...
moving /nix/store/y59cgqayvdhxy38ip46d6694jz7ags4l-php-7.2.10/sbin/* to /nix/store/y59cgqayvdhxy38ip46d6694jz7ags4l-php-7.2.10/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/91i5865jk1v26k4awp6arsnpbmrxndsp-php-7.2.10-dev
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/91i5865jk1v26k4awp6arsnpbmrxndsp-php-7.2.10-dev
checking for references to /build in /nix/store/91i5865jk1v26k4awp6arsnpbmrxndsp-php-7.2.10-dev...
/nix/store/y59cgqayvdhxy38ip46d6694jz7ags4l-php-7.2.10
```
