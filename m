From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php72Packages.apcu_bc: init at 1.0.4
Date: Wed, 07 Nov 2018 08:25:31 +0000
Message-ID: <49791.c436542832@nixpkgs.nixlore.dev>
In-Reply-To: <49791@nixpkgs.nixlore.dev>
References: <49791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49791#issuecomment-436542832
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49791&attempt_id=e8026386-b382-481c-a6c4-a268d29a5cb0)

Attempted: php71Packages.apcu, php71Packages.apcu_bc, php72Packages.apcu, php72Packages.apcu_bc

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/hm3gv3gbaidpxhznd05ynqqk61n1ilmh-php-apcu_bc-1.0.4
shrinking /nix/store/hm3gv3gbaidpxhznd05ynqqk61n1ilmh-php-apcu_bc-1.0.4/lib/php/extensions/apc.so
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hm3gv3gbaidpxhznd05ynqqk61n1ilmh-php-apcu_bc-1.0.4/lib
patching script interpreter paths in /nix/store/hm3gv3gbaidpxhznd05ynqqk61n1ilmh-php-apcu_bc-1.0.4
checking for references to /build in /nix/store/hm3gv3gbaidpxhznd05ynqqk61n1ilmh-php-apcu_bc-1.0.4...
/nix/store/bn06zyjggi5z3s9acl9flp5niqv2fx34-php-apcu-5.1.11
/nix/store/ba25hm0lbf3fyn6vll7vzawivbcgkbl0-php-apcu_bc-1.0.4
/nix/store/x3pgdfb59k5hhiiygfj4hdqbg5h0s5zd-php-apcu-5.1.11
/nix/store/hm3gv3gbaidpxhznd05ynqqk61n1ilmh-php-apcu_bc-1.0.4
```
