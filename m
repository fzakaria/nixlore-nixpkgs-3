From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ne: 3.1.1 -> 3.1.2
Date: Sun, 14 Oct 2018 11:10:46 +0000
Message-ID: <48388.c429617678@nixpkgs.nixlore.dev>
In-Reply-To: <48388@nixpkgs.nixlore.dev>
References: <48388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48388#issuecomment-429617678
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48388&attempt_id=76dd3d8e-7551-48a7-b803-b68152324d26)

Attempted: ne

Partial log (click to expand)
```
          ^
../src/spvw_sigsegv.d:82:5: note: here
     default:
     ^~~~~~~
make: *** [Makefile:1374: spvw.o] Error 1
builder for '/nix/store/hwqa85zm7649q2vpinx26l3qbkba29ab-clisp-2.49.drv' failed with exit code 2
cannot build derivation '/nix/store/46rw2vn7l7xdbvjjnc0ksvhxqa5mf98g-texlive-xindy.bin-2018.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/f0p4a6y4axm7d18da4v9b806n1f0553c-texlive-combined-medium-2018.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/9hl105wrra9lvx3snzr0cbj0n7andq5q-ne-3.1.2.drv': 1 dependencies couldn't be built
error: build of '/nix/store/9hl105wrra9lvx3snzr0cbj0n7andq5q-ne-3.1.2.drv' failed
```
