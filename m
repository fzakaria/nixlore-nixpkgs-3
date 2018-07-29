From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: drop 5.6 and 7.0
Date: Sun, 29 Jul 2018 18:36:34 +0000
Message-ID: <44197.c408696793@nixpkgs.nixlore.dev>
In-Reply-To: <44197@nixpkgs.nixlore.dev>
References: <44197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44197#issuecomment-408696793
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44197&attempt_id=beb6507c-08c2-40bf-8737-7e3add2569be)

Attempted: php

Partial log (click to expand)
```
/nix/store/4q8pdab4ldzhpyxi3cskcn379a0w5dnh-php-7.2.8/lib/build/config.guess: interpreter directive changed from " /bin/sh" to "/nix/store/dkh7l9a4sx7zqh8riqbj3z21sz25p8xy-bash-4.4-p23/bin/sh"
/nix/store/4q8pdab4ldzhpyxi3cskcn379a0w5dnh-php-7.2.8/lib/build/shtool: interpreter directive changed from "/bin/sh" to "/nix/store/dkh7l9a4sx7zqh8riqbj3z21sz25p8xy-bash-4.4-p23/bin/sh"
/nix/store/4q8pdab4ldzhpyxi3cskcn379a0w5dnh-php-7.2.8/lib/build/config.sub: interpreter directive changed from " /bin/sh" to "/nix/store/dkh7l9a4sx7zqh8riqbj3z21sz25p8xy-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/4q8pdab4ldzhpyxi3cskcn379a0w5dnh-php-7.2.8...
moving /nix/store/4q8pdab4ldzhpyxi3cskcn379a0w5dnh-php-7.2.8/sbin/* to /nix/store/4q8pdab4ldzhpyxi3cskcn379a0w5dnh-php-7.2.8/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/a902jv3gqnhz3qa88kc3q50q5v7zjdjh-php-7.2.8-dev
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/a902jv3gqnhz3qa88kc3q50q5v7zjdjh-php-7.2.8-dev
checking for references to /build in /nix/store/a902jv3gqnhz3qa88kc3q50q5v7zjdjh-php-7.2.8-dev...
/nix/store/4q8pdab4ldzhpyxi3cskcn379a0w5dnh-php-7.2.8
```
