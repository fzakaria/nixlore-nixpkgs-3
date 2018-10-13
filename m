From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] php: 7.1.22 -> 7.1.23, 7.2.10 -> 7.2.11
Date: Sat, 13 Oct 2018 06:46:49 +0000
Message-ID: <48228.c429516432@nixpkgs.nixlore.dev>
In-Reply-To: <48228@nixpkgs.nixlore.dev>
References: <48228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48228#issuecomment-429516432
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48228&attempt_id=f975bac7-d13c-488c-965c-e5f57e8a4a1d)

Attempted: php72

Partial log (click to expand)
```
/nix/store/csqkcsq6c6j7l485gvys8yvjkz7sn4jp-php-7.2.11/bin/pear: interpreter directive changed from "/bin/sh" to "/nix/store/017xymp5i03qzigafnfx7sgf6602gmzq-bash-4.4-p23/bin/sh"
/nix/store/csqkcsq6c6j7l485gvys8yvjkz7sn4jp-php-7.2.11/bin/php-config: interpreter directive changed from " /bin/sh" to "/nix/store/017xymp5i03qzigafnfx7sgf6602gmzq-bash-4.4-p23/bin/sh"
/nix/store/csqkcsq6c6j7l485gvys8yvjkz7sn4jp-php-7.2.11/bin/phpize: interpreter directive changed from "/bin/sh" to "/nix/store/017xymp5i03qzigafnfx7sgf6602gmzq-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/csqkcsq6c6j7l485gvys8yvjkz7sn4jp-php-7.2.11...
moving /nix/store/csqkcsq6c6j7l485gvys8yvjkz7sn4jp-php-7.2.11/sbin/* to /nix/store/csqkcsq6c6j7l485gvys8yvjkz7sn4jp-php-7.2.11/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/498sb8cvs4p7pr8kyh8fs8ljpsckk9s0-php-7.2.11-dev
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/498sb8cvs4p7pr8kyh8fs8ljpsckk9s0-php-7.2.11-dev
checking for references to /build in /nix/store/498sb8cvs4p7pr8kyh8fs8ljpsckk9s0-php-7.2.11-dev...
/nix/store/csqkcsq6c6j7l485gvys8yvjkz7sn4jp-php-7.2.11
```
