From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: 7.2.2 -> 7.2.3
Date: Fri, 02 Mar 2018 06:26:20 +0000
Message-ID: <36193.c369833811@nixpkgs.nixlore.dev>
In-Reply-To: <36193@nixpkgs.nixlore.dev>
References: <36193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36193#issuecomment-369833811
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36193&attempt_id=2f1b447b-8840-4fc8-86e6-e3fdb577eebe)

Partial log (click to expand)
```
/nix/store/4fbv5zr0x6wxa1zvp90srzi6n0ikd1g2-php-7.2.3/bin/pear: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
/nix/store/4fbv5zr0x6wxa1zvp90srzi6n0ikd1g2-php-7.2.3/bin/php-config: interpreter directive changed from " /bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
/nix/store/4fbv5zr0x6wxa1zvp90srzi6n0ikd1g2-php-7.2.3/bin/phpize: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/4fbv5zr0x6wxa1zvp90srzi6n0ikd1g2-php-7.2.3...
moving /nix/store/4fbv5zr0x6wxa1zvp90srzi6n0ikd1g2-php-7.2.3/sbin/* to /nix/store/4fbv5zr0x6wxa1zvp90srzi6n0ikd1g2-php-7.2.3/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/rwb4y3v102r7gabnckk5as1nhd7dxpbs-php-7.2.3-dev
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/rwb4y3v102r7gabnckk5as1nhd7dxpbs-php-7.2.3-dev
checking for references to /build in /nix/store/rwb4y3v102r7gabnckk5as1nhd7dxpbs-php-7.2.3-dev...
/nix/store/4fbv5zr0x6wxa1zvp90srzi6n0ikd1g2-php-7.2.3
```
