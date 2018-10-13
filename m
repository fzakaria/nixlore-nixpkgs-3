From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] php: 7.1.22 -> 7.1.23, 7.2.10 -> 7.2.11
Date: Sat, 13 Oct 2018 06:52:10 +0000
Message-ID: <48228.c429516729@nixpkgs.nixlore.dev>
In-Reply-To: <48228@nixpkgs.nixlore.dev>
References: <48228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48228#issuecomment-429516729
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48228&attempt_id=a4505193-48af-44da-88b1-5990d4961e03)

Attempted: php72

Partial log (click to expand)
```
/nix/store/b697y1kan2gyd09hacvx0j458xildbxc-php-7.2.11/bin/pear: interpreter directive changed from "/bin/sh" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/sh"
/nix/store/b697y1kan2gyd09hacvx0j458xildbxc-php-7.2.11/bin/phpize: interpreter directive changed from "/bin/sh" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/sh"
/nix/store/b697y1kan2gyd09hacvx0j458xildbxc-php-7.2.11/bin/php-config: interpreter directive changed from " /bin/sh" to "/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/b697y1kan2gyd09hacvx0j458xildbxc-php-7.2.11...
moving /nix/store/b697y1kan2gyd09hacvx0j458xildbxc-php-7.2.11/sbin/* to /nix/store/b697y1kan2gyd09hacvx0j458xildbxc-php-7.2.11/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/w1ryr939dba9pxshcc8jsid6np5m1ymz-php-7.2.11-dev
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/w1ryr939dba9pxshcc8jsid6np5m1ymz-php-7.2.11-dev
checking for references to /build in /nix/store/w1ryr939dba9pxshcc8jsid6np5m1ymz-php-7.2.11-dev...
/nix/store/b697y1kan2gyd09hacvx0j458xildbxc-php-7.2.11
```
