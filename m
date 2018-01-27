From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mariadb: fix connector-c library install_name on darwin
Date: Sat, 27 Jan 2018 22:54:58 +0000
Message-ID: <34345.r92038283@nixpkgs.nixlore.dev>
In-Reply-To: <34345@nixpkgs.nixlore.dev>
References: <34345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34345#pullrequestreview-92038283
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success for system: x86_64-linux

```
** testing if installed package can be loaded
* DONE (rgdal)
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/g6d9riz2yb3wrbcc9wglrrkhjn67dj7p-r-rgdal-1.2-16
shrinking /nix/store/g6d9riz2yb3wrbcc9wglrrkhjn67dj7p-r-rgdal-1.2-16/library/rgdal/libs/rgdal.so
strip is /nix/store/mdyy001q67hiks0g24ra53z7ckm4jfr4-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/g6d9riz2yb3wrbcc9wglrrkhjn67dj7p-r-rgdal-1.2-16
checking for references to /tmp/nix-build-r-rgdal-1.2-16.drv-0 in /nix/store/g6d9riz2yb3wrbcc9wglrrkhjn67dj7p-r-rgdal-1.2-16...
/nix/store/6kl22pij3n5qppcmlg3a6m8ny19yylqj-mariadb-10.2.12
/nix/store/g6d9riz2yb3wrbcc9wglrrkhjn67dj7p-r-rgdal-1.2-16
```
Full log: https://logs.nix.gsc.io/?key=nixos/nixpkgs.34345
