From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] patch-shebangs: respect cross compilation
Date: Mon, 23 Jul 2018 16:52:20 +0000
Message-ID: <43833.c407126023@nixpkgs.nixlore.dev>
In-Reply-To: <43833@nixpkgs.nixlore.dev>
References: <43833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43833#issuecomment-407126023
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43833&attempt_id=f51d2fb2-8118-4c7c-9559-c20e8ac7f2b2)

Attempted: stdenv

Partial log (click to expand)
```
cannot build derivation '/nix/store/cgjhj405hn4vqjdkkpq0vl5p741dxrlb-gnutar-1.30.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/3ivkas9asm1h8fjhng2jnjyafcm599ia-lzip-1.20.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/png6cqp088g3z1ygknjpwjwrllkwkw45-binutils-wrapper-2.30.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/kvcv7rmh6cn37c74zd7q9006hmkmsj3y-diffutils-3.6.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/2b1ns74wdjs3n4b7gfqsgkmxcd6dd39m-ed-1.14.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/2sb8vaxp46v1sncl1mgdww07nvvsqb0v-findutils-4.6.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/fv4d5pzf4f1cdq6ilmf9595j9jmngq1l-gcc-wrapper-7.3.0.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/f855vncmb644mnqp3899g5947vbh53j3-patch-2.7.6.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/s3z7wb7hp19wlha3wxdxhhdlchfxcglv-stdenv-linux.drv': 26 dependencies couldn't be built
error: build of '/nix/store/s3z7wb7hp19wlha3wxdxhhdlchfxcglv-stdenv-linux.drv' failed
```
