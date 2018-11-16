From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php72Packages.apcu_bc: init at 1.0.4
Date: Fri, 16 Nov 2018 15:04:01 +0000
Message-ID: <49791.c439420743@nixpkgs.nixlore.dev>
In-Reply-To: <49791@nixpkgs.nixlore.dev>
References: <49791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49791#issuecomment-439420743
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49791&attempt_id=762ce051-3a4d-43f4-a471-29a1f63d0ab1)

Attempted: php72Packages.apcu_bc

Partial log (click to expand)
```
install flags: SHELL=/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/bash EXTENSION_DIR=\$\(out\)/lib/php/extensions install
Installing shared extensions:     /nix/store/9nx8y0wa330pxax5mix53vd60n94d0kx-php-apcu_bc-1.0.4/lib/php/extensions/
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/9nx8y0wa330pxax5mix53vd60n94d0kx-php-apcu_bc-1.0.4
shrinking /nix/store/9nx8y0wa330pxax5mix53vd60n94d0kx-php-apcu_bc-1.0.4/lib/php/extensions/apc.so
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9nx8y0wa330pxax5mix53vd60n94d0kx-php-apcu_bc-1.0.4/lib
patching script interpreter paths in /nix/store/9nx8y0wa330pxax5mix53vd60n94d0kx-php-apcu_bc-1.0.4
checking for references to /build in /nix/store/9nx8y0wa330pxax5mix53vd60n94d0kx-php-apcu_bc-1.0.4...
/nix/store/9nx8y0wa330pxax5mix53vd60n94d0kx-php-apcu_bc-1.0.4
```
