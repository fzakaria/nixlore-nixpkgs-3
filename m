From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] php: 7.1.22 -> 7.1.23, 7.2.10 -> 7.2.11
Date: Sat, 13 Oct 2018 06:43:19 +0000
Message-ID: <48228.c429516263@nixpkgs.nixlore.dev>
In-Reply-To: <48228@nixpkgs.nixlore.dev>
References: <48228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48228#issuecomment-429516263
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48228&attempt_id=91c71e2b-8b4e-4158-b619-bfd46d960958)

Attempted: php71

The following builds were skipped because they don't evaluate on aarch64-linux: 72

Partial log (click to expand)
```
/nix/store/196n3f37xad8hh2swf9csbn20k9s8504-php-7.1.23/bin/pear: interpreter directive changed from "/bin/sh" to "/nix/store/017xymp5i03qzigafnfx7sgf6602gmzq-bash-4.4-p23/bin/sh"
/nix/store/196n3f37xad8hh2swf9csbn20k9s8504-php-7.1.23/bin/php-config: interpreter directive changed from " /bin/sh" to "/nix/store/017xymp5i03qzigafnfx7sgf6602gmzq-bash-4.4-p23/bin/sh"
/nix/store/196n3f37xad8hh2swf9csbn20k9s8504-php-7.1.23/bin/phpize: interpreter directive changed from "/bin/sh" to "/nix/store/017xymp5i03qzigafnfx7sgf6602gmzq-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/196n3f37xad8hh2swf9csbn20k9s8504-php-7.1.23...
moving /nix/store/196n3f37xad8hh2swf9csbn20k9s8504-php-7.1.23/sbin/* to /nix/store/196n3f37xad8hh2swf9csbn20k9s8504-php-7.1.23/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/2zg6rpz83aada9q4k8bb6lib01yjssa3-php-7.1.23-dev
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/2zg6rpz83aada9q4k8bb6lib01yjssa3-php-7.1.23-dev
checking for references to /build in /nix/store/2zg6rpz83aada9q4k8bb6lib01yjssa3-php-7.1.23-dev...
/nix/store/196n3f37xad8hh2swf9csbn20k9s8504-php-7.1.23
```
