From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: Enable mysqlnd as default
Date: Thu, 26 Jul 2018 11:21:52 +0000
Message-ID: <44117.c408064524@nixpkgs.nixlore.dev>
In-Reply-To: <44117@nixpkgs.nixlore.dev>
References: <44117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44117#issuecomment-408064524
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44117&attempt_id=8c5e1a30-a17c-4df0-adf9-91e5c2839dbe)

Attempted: php56, php70, php71

Partial log (click to expand)
```
/nix/store/c81b8ch46cdzmx707dnfn3nnf231r82p-php-7.1.19/bin/pear: interpreter directive changed from "/bin/sh" to "/nix/store/fcyxw5aslw3a82p33x5lhckj0mr6g1s4-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/c81b8ch46cdzmx707dnfn3nnf231r82p-php-7.1.19...
moving /nix/store/c81b8ch46cdzmx707dnfn3nnf231r82p-php-7.1.19/sbin/* to /nix/store/c81b8ch46cdzmx707dnfn3nnf231r82p-php-7.1.19/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/mpxbzzr41xflnii2r5lwap0bbcvg8bvw-php-7.1.19-dev
strip is /nix/store/a3nk8z2i7m7wa3jdckgv710n7j3yx4b5-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/mpxbzzr41xflnii2r5lwap0bbcvg8bvw-php-7.1.19-dev
checking for references to /build in /nix/store/mpxbzzr41xflnii2r5lwap0bbcvg8bvw-php-7.1.19-dev...
/nix/store/b34n5ak3xffiq8cvpzi6qzbmip16r3g1-php-5.6.36
/nix/store/6q70yl0igb9aspdnbmh43pfi23ax10pz-php-7.0.30
/nix/store/c81b8ch46cdzmx707dnfn3nnf231r82p-php-7.1.19
```
