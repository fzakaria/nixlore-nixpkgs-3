From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpPackages.xdebug26: 2.6.0 -> 2.6.1
Date: Fri, 07 Sep 2018 16:00:34 +0000
Message-ID: <46205.c419485939@nixpkgs.nixlore.dev>
In-Reply-To: <46205@nixpkgs.nixlore.dev>
References: <46205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46205#issuecomment-419485939
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46205&attempt_id=32fa52a6-26ce-4fab-abcb-2826bbb37004)

Attempted: php71Packages.xdebug26, php72Packages.xdebug26

Partial log (click to expand)
```

post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/w69p14gwrz8b3pfb4k6d0zmnacmphjkv-php-xdebug-2.6.1
shrinking /nix/store/w69p14gwrz8b3pfb4k6d0zmnacmphjkv-php-xdebug-2.6.1/lib/php/extensions/xdebug.so
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/w69p14gwrz8b3pfb4k6d0zmnacmphjkv-php-xdebug-2.6.1/lib
patching script interpreter paths in /nix/store/w69p14gwrz8b3pfb4k6d0zmnacmphjkv-php-xdebug-2.6.1
checking for references to /build in /nix/store/w69p14gwrz8b3pfb4k6d0zmnacmphjkv-php-xdebug-2.6.1...
/nix/store/w69p14gwrz8b3pfb4k6d0zmnacmphjkv-php-xdebug-2.6.1
/nix/store/d0vxbp37kn70s6fpzavk469jh8bj0jas-php-xdebug-2.6.1
```
