From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mosml: init at 2.10.1
Date: Fri, 10 Aug 2018 07:47:12 +0000
Message-ID: <44859.c412004345@nixpkgs.nixlore.dev>
In-Reply-To: <44859@nixpkgs.nixlore.dev>
References: <44859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44859#issuecomment-412004345
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44859&attempt_id=36daf3b0-c51e-4187-aaac-4512bcd8e42e)

Attempted: mosml

Partial log (click to expand)
```
make[1]: Entering directory '/private/tmp/nix-build-mosml-2.10.1.drv-0/mosml-ver-2.10.1/src/config'
sh autoconf gcc
Checking the sizes of integers and pointers...
This architecture seems to be neither 32 bits nor 64 bits.
Caml Light won't run on this architecture.
make[1]: *** [Makefile:13: runtime] Error 2
make[1]: Leaving directory '/private/tmp/nix-build-mosml-2.10.1.drv-0/mosml-ver-2.10.1/src/config'
make: *** [Makefile:26: world] Error 2
builder for '/nix/store/xi9md20vq8fsy93da1rg74nqvy4xnc1y-mosml-2.10.1.drv' failed with exit code 2
error: build of '/nix/store/xi9md20vq8fsy93da1rg74nqvy4xnc1y-mosml-2.10.1.drv' failed
```
