From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] php: 7.1.22 -> 7.1.23, 7.2.10 -> 7.2.11
Date: Thu, 11 Oct 2018 21:52:14 +0000
Message-ID: <48228.c429131590@nixpkgs.nixlore.dev>
In-Reply-To: <48228@nixpkgs.nixlore.dev>
References: <48228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48228#issuecomment-429131590
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48228&attempt_id=fa1953e8-a73d-4810-bce6-4d838db67729)

Attempted: php71, php72

Partial log (click to expand)
```
/nix/store/1cpq6gsl3wnxyxhfs6p32bvlc49x33lg-php-7.1.23/bin/phpize: interpreter directive changed from "/bin/sh" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/sh"
/nix/store/1cpq6gsl3wnxyxhfs6p32bvlc49x33lg-php-7.1.23/bin/php-config: interpreter directive changed from " /bin/sh" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/1cpq6gsl3wnxyxhfs6p32bvlc49x33lg-php-7.1.23...
moving /nix/store/1cpq6gsl3wnxyxhfs6p32bvlc49x33lg-php-7.1.23/sbin/* to /nix/store/1cpq6gsl3wnxyxhfs6p32bvlc49x33lg-php-7.1.23/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/khkq85lzln6zn2jpcr9q7rdfjy2m5nxb-php-7.1.23-dev
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/khkq85lzln6zn2jpcr9q7rdfjy2m5nxb-php-7.1.23-dev
checking for references to /build in /nix/store/khkq85lzln6zn2jpcr9q7rdfjy2m5nxb-php-7.1.23-dev...
/nix/store/1cpq6gsl3wnxyxhfs6p32bvlc49x33lg-php-7.1.23
/nix/store/j40rdr1yx2fhiy36d515vaiy3znabd8l-php-7.2.8
```
