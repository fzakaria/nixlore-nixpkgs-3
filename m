From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: 7.2.7 -> 7.2.8
Date: Wed, 18 Jul 2018 15:57:49 +0000
Message-ID: <43740.c405982818@nixpkgs.nixlore.dev>
In-Reply-To: <43740@nixpkgs.nixlore.dev>
References: <43740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43740#issuecomment-405982818
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43740&attempt_id=be4fe39e-b929-4e3c-ab24-0c478f665a34)

Attempted: php

Partial log (click to expand)
```
/nix/store/sbqn1mjj944wcdxlc1pjdf49cyjxmsxv-php-7.2.8/lib/build/config.guess: interpreter directive changed from " /bin/sh" to "/nix/store/z9qg7lpkrajdnlgw5pxp9yx984prl1fi-bash-4.4-p23/bin/sh"
/nix/store/sbqn1mjj944wcdxlc1pjdf49cyjxmsxv-php-7.2.8/lib/build/shtool: interpreter directive changed from "/bin/sh" to "/nix/store/z9qg7lpkrajdnlgw5pxp9yx984prl1fi-bash-4.4-p23/bin/sh"
/nix/store/sbqn1mjj944wcdxlc1pjdf49cyjxmsxv-php-7.2.8/lib/build/config.sub: interpreter directive changed from " /bin/sh" to "/nix/store/z9qg7lpkrajdnlgw5pxp9yx984prl1fi-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/sbqn1mjj944wcdxlc1pjdf49cyjxmsxv-php-7.2.8...
moving /nix/store/sbqn1mjj944wcdxlc1pjdf49cyjxmsxv-php-7.2.8/sbin/* to /nix/store/sbqn1mjj944wcdxlc1pjdf49cyjxmsxv-php-7.2.8/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/qn6fva5k6qv9fx5vvd1zcjhzvxqcmcy7-php-7.2.8-dev
strip is /nix/store/90vmpr41dzsx350k5argycaf693hnl1l-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/qn6fva5k6qv9fx5vvd1zcjhzvxqcmcy7-php-7.2.8-dev
checking for references to /build in /nix/store/qn6fva5k6qv9fx5vvd1zcjhzvxqcmcy7-php-7.2.8-dev...
/nix/store/sbqn1mjj944wcdxlc1pjdf49cyjxmsxv-php-7.2.8
```
