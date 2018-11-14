From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php72Packages.apcu_bc: init at 1.0.4
Date: Wed, 14 Nov 2018 02:37:37 +0000
Message-ID: <49791.c438516273@nixpkgs.nixlore.dev>
In-Reply-To: <49791@nixpkgs.nixlore.dev>
References: <49791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49791#issuecomment-438516273
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49791&attempt_id=54096179-121a-42e1-ad51-a994cebf4c73)

Attempted: php72Packages.apcu, php72Packages.apcu_bc

Partial log (click to expand)
```
Installing shared extensions:     /nix/store/9nx8y0wa330pxax5mix53vd60n94d0kx-php-apcu_bc-1.0.4/lib/php/extensions/
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/9nx8y0wa330pxax5mix53vd60n94d0kx-php-apcu_bc-1.0.4
shrinking /nix/store/9nx8y0wa330pxax5mix53vd60n94d0kx-php-apcu_bc-1.0.4/lib/php/extensions/apc.so
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9nx8y0wa330pxax5mix53vd60n94d0kx-php-apcu_bc-1.0.4/lib
patching script interpreter paths in /nix/store/9nx8y0wa330pxax5mix53vd60n94d0kx-php-apcu_bc-1.0.4
checking for references to /build in /nix/store/9nx8y0wa330pxax5mix53vd60n94d0kx-php-apcu_bc-1.0.4...
/nix/store/gs0li61r0qlyxg208g901z45z898gk6v-php-apcu-5.1.11
/nix/store/9nx8y0wa330pxax5mix53vd60n94d0kx-php-apcu_bc-1.0.4
```
