From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: Enable mysqlnd as default
Date: Thu, 26 Jul 2018 11:32:43 +0000
Message-ID: <44117.c408067069@nixpkgs.nixlore.dev>
In-Reply-To: <44117@nixpkgs.nixlore.dev>
References: <44117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44117#issuecomment-408067069
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44117&attempt_id=968f9083-d9e2-47e6-8118-88bf596e0c2c)

Attempted: php56, php70, php71

Partial log (click to expand)
```
/nix/store/q5m62m2k2jqcc21p5qsb36n7l5a5zcs8-php-7.1.19/bin/phpize: interpreter directive changed from "/bin/sh" to "/nix/store/n86k15k75jfjqx7k4lzprj055pm7ssjn-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/q5m62m2k2jqcc21p5qsb36n7l5a5zcs8-php-7.1.19...
moving /nix/store/q5m62m2k2jqcc21p5qsb36n7l5a5zcs8-php-7.1.19/sbin/* to /nix/store/q5m62m2k2jqcc21p5qsb36n7l5a5zcs8-php-7.1.19/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/98ydmdkm5v9gg0k4a0d8qpxl84qcv4cp-php-7.1.19-dev
strip is /nix/store/a245zacjzf3qw0davhvlfarihcy2yyrc-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/98ydmdkm5v9gg0k4a0d8qpxl84qcv4cp-php-7.1.19-dev
checking for references to /build in /nix/store/98ydmdkm5v9gg0k4a0d8qpxl84qcv4cp-php-7.1.19-dev...
/nix/store/yr9fci7ar1mjf6q0608zx9sfskzvjd38-php-5.6.36
/nix/store/8izflwahbzl7zm6fgx4hhdhv82mjvnvl-php-7.0.30
/nix/store/q5m62m2k2jqcc21p5qsb36n7l5a5zcs8-php-7.1.19
```
