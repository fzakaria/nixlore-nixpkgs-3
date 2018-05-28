From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php71: 7.1.17 -> 7.1.18
Date: Mon, 28 May 2018 17:47:18 +0000
Message-ID: <41145.c392577514@nixpkgs.nixlore.dev>
In-Reply-To: <41145@nixpkgs.nixlore.dev>
References: <41145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41145#issuecomment-392577514
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41145&attempt_id=824276fe-1ca6-43b8-b7f8-29b63a415a23)

Attempted: php71

Partial log (click to expand)
```
/nix/store/gmc3hl84i91j8gv7jfz8i38yj6b4m59v-php-7.1.18/lib/build/shtool: interpreter directive changed from "/bin/sh" to "/nix/store/m47apl3hq3i52fzy2cz24378p0xn4lyx-bash-4.4-p19/bin/sh"
/nix/store/gmc3hl84i91j8gv7jfz8i38yj6b4m59v-php-7.1.18/lib/build/config.guess: interpreter directive changed from " /bin/sh" to "/nix/store/m47apl3hq3i52fzy2cz24378p0xn4lyx-bash-4.4-p19/bin/sh"
/nix/store/gmc3hl84i91j8gv7jfz8i38yj6b4m59v-php-7.1.18/lib/build/config.sub: interpreter directive changed from " /bin/sh" to "/nix/store/m47apl3hq3i52fzy2cz24378p0xn4lyx-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/gmc3hl84i91j8gv7jfz8i38yj6b4m59v-php-7.1.18...
moving /nix/store/gmc3hl84i91j8gv7jfz8i38yj6b4m59v-php-7.1.18/sbin/* to /nix/store/gmc3hl84i91j8gv7jfz8i38yj6b4m59v-php-7.1.18/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/gsliifl4hff3awybwc0ldsgzlq8zlcrz-php-7.1.18-dev
strip is /nix/store/92d2ifxcni4n3zx9s8wnkcjlvnx5ajlc-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/gsliifl4hff3awybwc0ldsgzlq8zlcrz-php-7.1.18-dev
checking for references to /build in /nix/store/gsliifl4hff3awybwc0ldsgzlq8zlcrz-php-7.1.18-dev...
/nix/store/gmc3hl84i91j8gv7jfz8i38yj6b4m59v-php-7.1.18
```
