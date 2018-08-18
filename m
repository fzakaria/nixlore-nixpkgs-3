From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php71: 7.1.20 -> 7.1.21
Date: Sat, 18 Aug 2018 10:25:55 +0000
Message-ID: <45296.c414048176@nixpkgs.nixlore.dev>
In-Reply-To: <45296@nixpkgs.nixlore.dev>
References: <45296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45296#issuecomment-414048176
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45296&attempt_id=9da607b4-f976-4c7b-ad7d-133801c19fa2)

Attempted: php71

Partial log (click to expand)
```
/nix/store/bv5zbh9fy0viknf1gxbm08pfxy1qh7p6-php-7.1.21/bin/pear: interpreter directive changed from "/bin/sh" to "/nix/store/79b6s2wql94lwk8dyib2jc4fq8ixl13f-bash-4.4-p23/bin/sh"
/nix/store/bv5zbh9fy0viknf1gxbm08pfxy1qh7p6-php-7.1.21/bin/peardev: interpreter directive changed from "/bin/sh" to "/nix/store/79b6s2wql94lwk8dyib2jc4fq8ixl13f-bash-4.4-p23/bin/sh"
/nix/store/bv5zbh9fy0viknf1gxbm08pfxy1qh7p6-php-7.1.21/bin/phpize: interpreter directive changed from "/bin/sh" to "/nix/store/79b6s2wql94lwk8dyib2jc4fq8ixl13f-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/bv5zbh9fy0viknf1gxbm08pfxy1qh7p6-php-7.1.21...
moving /nix/store/bv5zbh9fy0viknf1gxbm08pfxy1qh7p6-php-7.1.21/sbin/* to /nix/store/bv5zbh9fy0viknf1gxbm08pfxy1qh7p6-php-7.1.21/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/r206g5hprfl83x0j39nq7isdbcc2x6fa-php-7.1.21-dev
strip is /nix/store/553rihc190vsyy8b22iqcq25a6489h8y-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/r206g5hprfl83x0j39nq7isdbcc2x6fa-php-7.1.21-dev
checking for references to /build in /nix/store/r206g5hprfl83x0j39nq7isdbcc2x6fa-php-7.1.21-dev...
/nix/store/bv5zbh9fy0viknf1gxbm08pfxy1qh7p6-php-7.1.21
```
