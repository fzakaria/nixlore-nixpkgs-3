From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php71: 7.1.20 -> 7.1.21
Date: Sat, 18 Aug 2018 10:37:39 +0000
Message-ID: <45296.c414048740@nixpkgs.nixlore.dev>
In-Reply-To: <45296@nixpkgs.nixlore.dev>
References: <45296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45296#issuecomment-414048740
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45296&attempt_id=7f914141-22a6-4f1e-9afb-59ad2a2346c0)

Attempted: php71

Partial log (click to expand)
```
/nix/store/jnwphzrd1i48r3dzrnf27xyc96flqngd-php-7.1.21/bin/pear: interpreter directive changed from "/bin/sh" to "/nix/store/x8npv3gr1rq1pf6gqpcdb9b68374pfd6-bash-4.4-p23/bin/sh"
/nix/store/jnwphzrd1i48r3dzrnf27xyc96flqngd-php-7.1.21/bin/php-config: interpreter directive changed from " /bin/sh" to "/nix/store/x8npv3gr1rq1pf6gqpcdb9b68374pfd6-bash-4.4-p23/bin/sh"
/nix/store/jnwphzrd1i48r3dzrnf27xyc96flqngd-php-7.1.21/bin/phpize: interpreter directive changed from "/bin/sh" to "/nix/store/x8npv3gr1rq1pf6gqpcdb9b68374pfd6-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/jnwphzrd1i48r3dzrnf27xyc96flqngd-php-7.1.21...
moving /nix/store/jnwphzrd1i48r3dzrnf27xyc96flqngd-php-7.1.21/sbin/* to /nix/store/jnwphzrd1i48r3dzrnf27xyc96flqngd-php-7.1.21/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/qsyvy30hj0i6w5fj6ayvyjm2m77k1ygk-php-7.1.21-dev
strip is /nix/store/4md2i310zklkkl5j41yw70gcwgn4kav5-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/qsyvy30hj0i6w5fj6ayvyjm2m77k1ygk-php-7.1.21-dev
checking for references to /build in /nix/store/qsyvy30hj0i6w5fj6ayvyjm2m77k1ygk-php-7.1.21-dev...
/nix/store/jnwphzrd1i48r3dzrnf27xyc96flqngd-php-7.1.21
```
