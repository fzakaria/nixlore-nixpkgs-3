From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Enable musl support for ebtables
Date: Fri, 23 Nov 2018 10:53:27 +0000
Message-ID: <50242.c441210194@nixpkgs.nixlore.dev>
In-Reply-To: <50242@nixpkgs.nixlore.dev>
References: <50242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50242#issuecomment-441210194
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50242&attempt_id=a2c61ead-2873-459f-a28d-3194f063ba8b)

Attempted: pkgsCross.aarch64-multiplatform.ebtables

Partial log (click to expand)
```
make[1]: *** [Makefile:215: elf/subdir_lib] Error 2
make[1]: Leaving directory '/private/tmp/nix-build-glibc-2.27-aarch64-unknown-linux-gnu.drv-0/glibc-2.27'
make: *** [Makefile:9: all] Error 2
builder for '/nix/store/psazcng4ss3pljgv53b0y11s08sj8a4n-glibc-2.27-aarch64-unknown-linux-gnu.drv' failed with exit code 2
cannot build derivation '/nix/store/11nnhh4n52p47xlli793h37d8zw4w081-aarch64-unknown-linux-gnu-binutils-wrapper-2.30.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/6h1vwqwczk63vy28abrzpyg5hiaqqdlv-aarch64-unknown-linux-gnu-stage-final-gcc-debug-7.3.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/4rdafyx56sj4lklfrfj5scb5078i3cra-aarch64-unknown-linux-gnu-stage-final-gcc-debug-wrapper-7.3.0.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/b3aaf010356si39jlp8aqgm0lw8y8w14-stdenv-darwin.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/jchsrclfwql55xdzqbhdjkd2gkym97mh-ebtables-2.0.10-4-aarch64-unknown-linux-gnu.drv': 1 dependencies couldn't be built
error: build of '/nix/store/jchsrclfwql55xdzqbhdjkd2gkym97mh-ebtables-2.0.10-4-aarch64-unknown-linux-gnu.drv' failed
```
