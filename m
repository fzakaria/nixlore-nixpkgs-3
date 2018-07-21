From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: get rid of composableDerivation
Date: Sat, 21 Jul 2018 17:38:50 +0000
Message-ID: <43900.c406811967@nixpkgs.nixlore.dev>
In-Reply-To: <43900@nixpkgs.nixlore.dev>
References: <43900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43900#issuecomment-406811967
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43900&attempt_id=84c522d4-4b7f-4cab-b824-a013492e6466)

Attempted: php56, php70, php71, php72

Partial log (click to expand)
```
checking for references to /build in /nix/store/li76lwnzlgyyqkijj8qas6d8ls764d7m-php-7.1.19...
moving /nix/store/li76lwnzlgyyqkijj8qas6d8ls764d7m-php-7.1.19/sbin/* to /nix/store/li76lwnzlgyyqkijj8qas6d8ls764d7m-php-7.1.19/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/5fznaqs7qxxxbg1b4vrx6d6656fd06gc-php-7.1.19-dev
strip is /nix/store/7iyn7gn33i7xxjgmwf25k20246y6nd9d-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/5fznaqs7qxxxbg1b4vrx6d6656fd06gc-php-7.1.19-dev
checking for references to /build in /nix/store/5fznaqs7qxxxbg1b4vrx6d6656fd06gc-php-7.1.19-dev...
/nix/store/sg8xf7qviqdb1bl3xvskkyxgdqvxaihk-php-5.6.36
/nix/store/k7ii5i8l2gsbdas57s4qfmma7s6h48wj-php-7.0.30
/nix/store/li76lwnzlgyyqkijj8qas6d8ls764d7m-php-7.1.19
/nix/store/37n40fzbz5nz0p0i66rc1la0hpa0kgsv-php-7.2.7
```
