From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] php: 7.1.22 -> 7.1.23, 7.2.10 -> 7.2.11
Date: Thu, 11 Oct 2018 21:17:24 +0000
Message-ID: <48228.c429121774@nixpkgs.nixlore.dev>
In-Reply-To: <48228@nixpkgs.nixlore.dev>
References: <48228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48228#issuecomment-429121774
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48228&attempt_id=82af0f56-1239-44cd-aa65-8fb1a043f71e)

Attempted: php71, php72

Partial log (click to expand)
```
/nix/store/kkjmq9j2jlj2rqazchr7kv00vk6zgf1q-php-7.2.8/bin/php-config: interpreter directive changed from " /bin/sh" to "/nix/store/017xymp5i03qzigafnfx7sgf6602gmzq-bash-4.4-p23/bin/sh"
/nix/store/kkjmq9j2jlj2rqazchr7kv00vk6zgf1q-php-7.2.8/bin/phpize: interpreter directive changed from "/bin/sh" to "/nix/store/017xymp5i03qzigafnfx7sgf6602gmzq-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/kkjmq9j2jlj2rqazchr7kv00vk6zgf1q-php-7.2.8...
moving /nix/store/kkjmq9j2jlj2rqazchr7kv00vk6zgf1q-php-7.2.8/sbin/* to /nix/store/kkjmq9j2jlj2rqazchr7kv00vk6zgf1q-php-7.2.8/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/fwlkph4zhnwi40mrwg9nqsfskawacffy-php-7.2.8-dev
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/fwlkph4zhnwi40mrwg9nqsfskawacffy-php-7.2.8-dev
checking for references to /build in /nix/store/fwlkph4zhnwi40mrwg9nqsfskawacffy-php-7.2.8-dev...
/nix/store/196n3f37xad8hh2swf9csbn20k9s8504-php-7.1.23
/nix/store/kkjmq9j2jlj2rqazchr7kv00vk6zgf1q-php-7.2.8
```
