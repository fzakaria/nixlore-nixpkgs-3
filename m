From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php71: 7.1.17 -> 7.1.18
Date: Sun, 27 May 2018 17:58:28 +0000
Message-ID: <41145.c392351100@nixpkgs.nixlore.dev>
In-Reply-To: <41145@nixpkgs.nixlore.dev>
References: <41145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41145#issuecomment-392351100
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41145&attempt_id=c3c33dfb-3b7c-4fae-ab14-ec5e28b8a47e)

Attempted: php71

Partial log (click to expand)
```
/nix/store/vpzb34fmfjqyvw4cmplcslgki7x3skf5-php-7.1.18/bin/pear: interpreter directive changed from "/bin/sh" to "/nix/store/vnb8q2h7951gd551nm2vq2g6n8296g5b-bash-4.4-p19/bin/sh"
/nix/store/vpzb34fmfjqyvw4cmplcslgki7x3skf5-php-7.1.18/bin/php-config: interpreter directive changed from " /bin/sh" to "/nix/store/vnb8q2h7951gd551nm2vq2g6n8296g5b-bash-4.4-p19/bin/sh"
/nix/store/vpzb34fmfjqyvw4cmplcslgki7x3skf5-php-7.1.18/bin/phpize: interpreter directive changed from "/bin/sh" to "/nix/store/vnb8q2h7951gd551nm2vq2g6n8296g5b-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/vpzb34fmfjqyvw4cmplcslgki7x3skf5-php-7.1.18...
moving /nix/store/vpzb34fmfjqyvw4cmplcslgki7x3skf5-php-7.1.18/sbin/* to /nix/store/vpzb34fmfjqyvw4cmplcslgki7x3skf5-php-7.1.18/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/gx5kygjkw8mz8gllryvvdmm41hcqdg2w-php-7.1.18-dev
strip is /nix/store/8yfik687kfccisxnad42j19lfb7ij9b4-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/gx5kygjkw8mz8gllryvvdmm41hcqdg2w-php-7.1.18-dev
checking for references to /build in /nix/store/gx5kygjkw8mz8gllryvvdmm41hcqdg2w-php-7.1.18-dev...
/nix/store/vpzb34fmfjqyvw4cmplcslgki7x3skf5-php-7.1.18
```
