From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: 7.2.8 -> 7.2.9
Date: Thu, 16 Aug 2018 22:07:57 +0000
Message-ID: <45159.c413699432@nixpkgs.nixlore.dev>
In-Reply-To: <45159@nixpkgs.nixlore.dev>
References: <45159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45159#issuecomment-413699432
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45159&attempt_id=4b9c291c-bf4c-446f-ae80-562665d19cee)

Attempted: php

Partial log (click to expand)
```
/nix/store/cdm30aq49sq5w059i5zbj4a25qkai0y4-php-7.2.9/bin/pear: interpreter directive changed from "/bin/sh" to "/nix/store/7q3ayirslrcva28wava6zpjcflcz1h3b-bash-4.4-p23/bin/sh"
/nix/store/cdm30aq49sq5w059i5zbj4a25qkai0y4-php-7.2.9/bin/php-config: interpreter directive changed from " /bin/sh" to "/nix/store/7q3ayirslrcva28wava6zpjcflcz1h3b-bash-4.4-p23/bin/sh"
/nix/store/cdm30aq49sq5w059i5zbj4a25qkai0y4-php-7.2.9/bin/phpize: interpreter directive changed from "/bin/sh" to "/nix/store/7q3ayirslrcva28wava6zpjcflcz1h3b-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/cdm30aq49sq5w059i5zbj4a25qkai0y4-php-7.2.9...
moving /nix/store/cdm30aq49sq5w059i5zbj4a25qkai0y4-php-7.2.9/sbin/* to /nix/store/cdm30aq49sq5w059i5zbj4a25qkai0y4-php-7.2.9/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/vik93qfk3j6fs8nnf2wjr1rmw9w1hc6c-php-7.2.9-dev
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/vik93qfk3j6fs8nnf2wjr1rmw9w1hc6c-php-7.2.9-dev
checking for references to /build in /nix/store/vik93qfk3j6fs8nnf2wjr1rmw9w1hc6c-php-7.2.9-dev...
/nix/store/cdm30aq49sq5w059i5zbj4a25qkai0y4-php-7.2.9
```
