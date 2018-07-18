From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: 7.2.7 -> 7.2.8
Date: Wed, 18 Jul 2018 16:38:21 +0000
Message-ID: <43740.c405996417@nixpkgs.nixlore.dev>
In-Reply-To: <43740@nixpkgs.nixlore.dev>
References: <43740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43740#issuecomment-405996417
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43740&attempt_id=70901f3a-2fa4-444c-acd0-5fc57dd5d749)

Attempted: php

Partial log (click to expand)
```
/nix/store/cgw6qqb25wgf7hdlan4bhkd6wfdg0490-php-7.2.8/bin/pear: interpreter directive changed from "/bin/sh" to "/nix/store/3swzdhnphnbxjcyx2bkk1gh9k8gi3kl6-bash-4.4-p23/bin/sh"
/nix/store/cgw6qqb25wgf7hdlan4bhkd6wfdg0490-php-7.2.8/bin/php-config: interpreter directive changed from " /bin/sh" to "/nix/store/3swzdhnphnbxjcyx2bkk1gh9k8gi3kl6-bash-4.4-p23/bin/sh"
/nix/store/cgw6qqb25wgf7hdlan4bhkd6wfdg0490-php-7.2.8/bin/phpize: interpreter directive changed from "/bin/sh" to "/nix/store/3swzdhnphnbxjcyx2bkk1gh9k8gi3kl6-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/cgw6qqb25wgf7hdlan4bhkd6wfdg0490-php-7.2.8...
moving /nix/store/cgw6qqb25wgf7hdlan4bhkd6wfdg0490-php-7.2.8/sbin/* to /nix/store/cgw6qqb25wgf7hdlan4bhkd6wfdg0490-php-7.2.8/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/2rv7c7a95hx86ixlmx1xcsik4c2ax9n0-php-7.2.8-dev
strip is /nix/store/7iyn7gn33i7xxjgmwf25k20246y6nd9d-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/2rv7c7a95hx86ixlmx1xcsik4c2ax9n0-php-7.2.8-dev
checking for references to /build in /nix/store/2rv7c7a95hx86ixlmx1xcsik4c2ax9n0-php-7.2.8-dev...
/nix/store/cgw6qqb25wgf7hdlan4bhkd6wfdg0490-php-7.2.8
```
