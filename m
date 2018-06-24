From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] phpPackages.apcu: {4.0.7,5.1.8} -> {4.0.7,5.1.11}
Date: Sun, 24 Jun 2018 20:03:54 +0000
Message-ID: <42385.c399783536@nixpkgs.nixlore.dev>
In-Reply-To: <42385@nixpkgs.nixlore.dev>
References: <42385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42385#issuecomment-399783536
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42385&attempt_id=86d0b8e0-ef10-44f7-9b96-b2828f4138dc)

Attempted: phpPackages.apcu, phpPackages.apcu51, php56Packages.apcu40

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ka43rfgx8a668iwy707fgswqnxhbngpd-php-apcu-5.1.11
shrinking /nix/store/ka43rfgx8a668iwy707fgswqnxhbngpd-php-apcu-5.1.11/lib/php/extensions/apcu.so
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ka43rfgx8a668iwy707fgswqnxhbngpd-php-apcu-5.1.11/lib
patching script interpreter paths in /nix/store/ka43rfgx8a668iwy707fgswqnxhbngpd-php-apcu-5.1.11
checking for references to /build in /nix/store/ka43rfgx8a668iwy707fgswqnxhbngpd-php-apcu-5.1.11...
/nix/store/ka43rfgx8a668iwy707fgswqnxhbngpd-php-apcu-5.1.11
/nix/store/ka43rfgx8a668iwy707fgswqnxhbngpd-php-apcu-5.1.11
/nix/store/qdz7ahmiccqq6x76az6c2i9ycjxrnyri-php-apcu-4.0.11
```
